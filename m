From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium missing desktop actions
Date: Sun, 24 Mar 2019 22:09:15 +0000
Message-ID: <58226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are creating chromium desktop file ourselves:

https://github.com/NixOS/nixpkgs/blob/5699e8edc7243fce3ed2332e76c04c7469f78d4b/pkgs/applications/networking/browsers/chromium/default.nix#L45-L68

But we are not adding desktop actions (_Open new anonymous window_, etc.).

Perhaps we should use the upstream file like Arch does:

https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/chromium&id=b466f9b266526b4524861bb61df6c7ff63b994b1#n204

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58226
