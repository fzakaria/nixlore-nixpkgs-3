From: "vanceism7" <vanceism7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hibernate acts the same as shut down
Date: Mon, 07 Oct 2019 00:00:51 +0000
Message-ID: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548
X-GitHub-Login: vanceism7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hibernating my computer seems to act the same as shutting down. It goes through the process like its going to hibernate, but upon turning back on the computer, it just goes through a standard startup sequence as if I had just selected the `shut down` option

**To Reproduce**
Just using the xfce whisker menu, I click `log out` -> `hibernate`

**Expected behavior**
The computer hibernates and resumes where I left off when I turn it back on

**Additional context**
I don't think its my computer itself that is the problem, I moved over from arch linux (manjaro) and hibernate worked fine on there.

**Metadata**
 - Laptop Make/Model: `Acer Aspire E 15 (E5-573-5653)`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 19.03.173547.2c61951df92 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I do have a swap partition (not sure if that matters but I saw swap mentioned in other issues relating to hibernate). 
Also, my main hdd is a solid state drive

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70548
