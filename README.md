# Iris desktop downloads

This repository only holds what people download for the Iris desktop app. The app's
code lives elsewhere.

- Windows: https://iris-web-beta.vercel.app/desktop/windows
- Mac: https://iris-web-beta.vercel.app/desktop/mac
- Linux (Sam OS, Fedora, any computer with Flatpak): https://iris-web-beta.vercel.app/desktop/linux

Windows and Mac update themselves from the newest release here.

Linux updates come through Flatpak from the signed Iris channel on this repository's
GitHub Pages (`linux/repo/`, read through the website's forward
`https://iris-web-beta.vercel.app/desktop/linux/repo/`). Every version in it is signed with
the Iris key in `linux/iris-linux-channel.gpg`
(fingerprint `449B 8AF2 53FB C18C 1341 CE8B 1032 6460 5A8E BD74`); installed copies
refuse anything else. Each Linux build is the release `linux-v<version>`, and the
"Linux channel" workflow signs it into the channel.
