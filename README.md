# Sirius

Sirius is my personal OS image built from Fedora Silverblue.

The display brand is **Sirius**. The repository, image, and package prefix remain
`sirius-os`; the technical os-release ID remains `siriusos`.

---

## Components

- Fedora Silverblue (base)
- libvirt and virt-manager, with a working NAT bridge
  (via [`sirius-os-virtualization`](https://github.com/jonathonp3/sirius-os-virtualization))
- Private Internet Access VPN client
  (via [`sirius-os-pia-installer`](https://github.com/jonathonp3/sirius-os-pia-installer))
- Docker
- Capella terminal, replacing GNOME Terminal and Ptyxis
  (via [`sirius-os-terminal`](https://github.com/jonathonp3/sirius-os-terminal))
- Vela file manager (via [`sirius-os-file-manager`](https://github.com/jonathonp3/sirius-os-file-manager))

The virtualization stack and the PIA installer are provided by the
[Sirius Provisioning Framework](https://github.com/jonathonp3/sirius-provisioning-framework)
(SPF). Sirius uses SPF packages.

The PIA installer package contains only provisioning and automation
scripts. It does not include any Private Internet Access source code or
binaries. The PIA Linux application is fetched from the official PIA
website during the first-boot extraction phase and is prepared to run
natively on the Atomic system.

---

## License

See `LICENSE`

---

## Step 1. Rebase to Sirius (First Hop (Unverified))

1. Rebase from Fedora Silverblue to the unsigned Sirius image:
```bash
   sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/jonathonp3/sirius-os:latest
```

2. Reboot to complete the rebase:
```bash
systemctl reboot
```

## Step 2. Rebase to ostree-image-signed (Second Hop (signed)): 

1. Enable "Factory Merge" moves key and policy into place.
```bash
sudo rpm-ostree rebase ostree-image-signed:docker://ghcr.io/jonathonp3/sirius-os:latest
```

2. Reboot again to complete the installation
```bash
systemctl reboot
```

---


## Upgrade 
Upgrade to the latest build
```bash
rpm-ostree upgrade
```

Check status
```bash
rpm-ostree status
```

---


## How to build an ISO

1. Create the installer runtime:

```bash
podman run --pull always --rm ghcr.io/blue-build/cli:latest-installer | bash
```

2. Generate the ISO from the repository image:
```bash
sudo bluebuild generate-iso --iso-name sirius-os.iso image ghcr.io/jonathonp3/sirius-os
```

---


## Rebase to unsigned official Silverblue 44

Sirius policy is set to reject everything that isn't signed by the repository key. You will need to reset local policy to allow unsigned images:

1.  To reset local policy:
```bash
sudo bash -c 'cat <<EOF > /etc/containers/policy.json
{
    "default": [
        {
            "type": "insecureAcceptAnything"
        }
    ]
}
EOF'
```

2. Rebase to Official Fedora Silverblue 44:
```bash
sudo rpm-ostree rebase \
  ostree-unverified-registry:quay.io/fedora/fedora-silverblue:44
```

---


Note: Fedora has moved Silverblue to be delivered as a container (OCI) image, which is pulled via ostree-unverified-registry: rather than the legacy fedora: OSTree remote.
