From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kscreen: dual screen connected via HDMI
Date: Wed, 14 Mar 2018 17:52:03 +0000
Message-ID: <36998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36998
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I remove the HDMI cable, I expect the task bar to be displayed on the laptop, because the laptop then would become my main screen.

What actually happens is that there is no change on the laptop screen. When connected via USB-C (to another monitor with higher resolution) this problem doesn't happen. 

### Steps to reproduce
Configure like this:
![image](https://user-images.githubusercontent.com/34454443/37420940-617e9bc4-27b8-11e8-9c4a-0c3e6a324677.png)

Disconnect HDMI connected monitor cable from the laptop. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.git.c665fcc (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36998
