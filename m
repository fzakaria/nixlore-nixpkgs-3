From: "houqp" <houqp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error on nix-env -u after channel update
Date: Mon, 12 Oct 2015 00:46:25 +0000
Message-ID: <10337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10337
X-GitHub-Login: houqp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting following error after a channel update:

```
error: attribute ‘replaceStrings’ missing, at /nix/store/22a8s3q4zvjkcrbpnv9dx8damc0mrzf9-nixpkgs-16.03pre70277.3d0c064/nixpkgs/pkgs/applications/editors/geany/with-vte.nix:2:12
```

How can I help debug this issue? FWIW:

```
 $ nix-channel --version
nix-channel (Nix) 1.9

 $ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10337
