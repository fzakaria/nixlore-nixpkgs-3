From: "xel" <xel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /run/cryptsetup is missing!
Date: Tue, 28 Apr 2020 20:06:17 +0000
Message-ID: <86248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86248
X-GitHub-Login: xel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Seemingly harmless warning being displayed.  
WARNING: Locking directory /run/cryptsetup is missing!

I first noticed this on unstable while doing a clean install for a new machine. Tested again on
 the 20.03 graphical installer live system just to make sure it wasn't an isolated case on the unstable. 

I haven't tested this fully 
**To Reproduce** 
Steps to reproduce the behavior:
1. Run any of the installers
2. Run cryptsetup on a fresh partition
3. Complete the password prompt phase

**Expected behavior**
There should be no warning after the password prompt.

**Screenshots**
![screenie](https://user-images.githubusercontent.com/886449/80528722-ebec2980-8985-11ea-9504-c163bfe842b2.png)

**Notify maintainers**

**Metadata**

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1577.74a80c5a9ab (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1577.74a80c5a9ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86248
