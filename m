From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable crashes when interacting with filesystem
Date: Sat, 02 Nov 2019 01:36:56 +0000
Message-ID: <72512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72512
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`google-chrome-stable` 77.0.3865.120 crashes when attempting to interact with the filesystem. Appears to be the same as in https://github.com/NixOS/nixpkgs/issues/51870. 

**Steps to reproduce the behavior:**
Attempt to upload, download, or print a file from Chrome.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b, nixos-hardware, unstable-20.03pre196836.1c40ee6fc44"`
 - channels(sophia): `"nixos-19.09pre174426.acbdaa569f4, nixos-18.09-18.09.2505.46d3867a08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72512
