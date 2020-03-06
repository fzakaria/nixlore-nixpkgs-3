From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: skype is outdated
Date: Fri, 06 Mar 2020 06:40:12 +0000
Message-ID: <81868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81868
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Current download address for the skype is outdated and has been removed**
A clear and concise description of what the bug is.
In channel nixos-19.09, The package nixos.skype corresponds to version skypeforlinux-8.51.0.72, the download link of which has been outdated.

The oldest available version is `skypeforlinux_8.55.0.135_amd64.deb`, according to 
[https://repo.skype.com/deb/pool/main/s/skypeforlinux/](https://repo.skype.com/deb/pool/main/s/skypeforlinux/)

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.skype

**Expected behavior**
Successful installation

**Screenshots**
```bash
$> nix-env -iA nixos.skype                                                                                                  ✔  10037  14:31:35
installing 'skypeforlinux-8.51.0.72'
these derivations will be built:
  /nix/store/0q324cb687ij0czrw1xigf0mw4n6f8c0-skypeforlinux_8.51.0.72_amd64.deb.drv
  /nix/store/6v3ihz89yd8qzmbbvcn290pr81gr8k2n-skypeforlinux-8.51.0.72.drv
building '/nix/store/0q324cb687ij0czrw1xigf0mw4n6f8c0-skypeforlinux_8.51.0.72_amd64.deb.drv'...

trying https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_8.51.0.72_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download skypeforlinux_8.51.0.72_amd64.deb from any mirror
builder for '/nix/store/0q324cb687ij0czrw1xigf0mw4n6f8c0-skypeforlinux_8.51.0.72_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/6v3ihz89yd8qzmbbvcn290pr81gr8k2n-skypeforlinux-8.51.0.72.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6v3ihz89yd8qzmbbvcn290pr81gr8k2n-skypeforlinux-8.51.0.72.drv' failed
```

**Additional context**
No

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2201.7d31bbceaa1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2201.7d31bbceaa1"`
 - channels(astrojhgu): `"nixos-19.09beta317.88f32cca5a4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81868
