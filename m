From: "manvithn" <manvithn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why are there two attribute paths for yarn?
Date: Tue, 19 Feb 2019 08:56:32 +0000
Message-ID: <56038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56038
X-GitHub-Login: manvithn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I currently see two attribute paths for yarn: `nixpkgs.yarn` and `nixpkgs.nodePackages.yarn`. The first seems to come from `pkgs/development/tools/yarn` while the second comes from `pkgs/development/node-packages`. I'm not sure I understand why we need both of these.


### Steps to reproduce
`nix-env -qaPA 'nixpkgs.yarn'`
`nix-env -qaPA 'nixpkgs.nodePackages.yarn'`


## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(manvithn): `"nixpkgs-19.03pre168808.b8d7c0cab5e"`
 - nixpkgs: `/Users/manvithn/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56038
