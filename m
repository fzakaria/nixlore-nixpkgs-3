From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 19.09 - SDDM && Plasma5 not starting - Core Dumped
Date: Fri, 14 Feb 2020 02:40:56 +0000
Message-ID: <80082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80082
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After the last update, my sddm won't start anymore for some reasons. 

I have seen `Core Dumped` in `tty7` after stopping the `display-manager` service. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install Plasma 5
2. Reboot

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.18, NixOS, 19.09.2070.b9cb3b2fb2f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6895_84de821`
 - channels(root): `"nixos-19.09.2070.b9cb3b2fb2f"`
 - channels(jflabonte): `"nixpkgs-19.09.2070.b9cb3b2fb2f"`
 - nixpkgs: `/home/jflabonte/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80082
