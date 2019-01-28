From: "allowthere" <allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo crontab -e doesn't work.
Date: Mon, 28 Jan 2019 18:28:14 +0000
Message-ID: <54827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54827
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `sudo crontab -e", I get 

    no crontab for root - using an empty one
    /bin/sh: /usr/bin/vi: No such file or directory
    crontab: "/usr/bin/vi" exited with status 127

Now I agree that I probably shouldn't do that (I should keep my crontab in `configuration.nix`), but a better error message would probably be better.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 
- system: `"x86_64-linux"`
- host os: `Linux 4.14.95, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.1.3`
- channels(root): `"nixos-18.09.1985.749a3a0d00b"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54827
