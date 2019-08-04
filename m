From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden: opens developer console/devtools on launch
Date: Sun, 04 Aug 2019 00:10:31 +0000
Message-ID: <65889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65889
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am packaging the electron app [bitwarden desktop](https://github.com/NixOS/nixpkgs/pull/65764) and it has what I believe to be a bug. I'm not sure if it's something I did/didn't do while packaging or something on their end. When the app opens the devtools window is open by default. It can be closed with a click or F12. This is strange to me but I haven't confirmed it is not intended behavior.

**To Reproduce**
Open the `bitwarden` application from the above PR.

**Expected behavior**
I don't think devtools pane should be open by default.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.09pre186857.239fffc90d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186857.239fffc90d7, nixos-1803-18.03.133402.cb0e20d6db9, nixos-1809-18.09.2574.a7e559a5504, nixos-1903-19.03.173214.4cc5592fe2d, nixos-stable-18.09, nixos-unstable-19.09pre186857.239fffc90d7"`
 - channels(kiwi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65889
