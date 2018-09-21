From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsyslog not working as expected
Date: Fri, 21 Sep 2018 14:46:39 +0000
Message-ID: <47130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47130
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've enabled rsyslog on a server but I don't see any files being generated under /var/log from rsyslog. I would expect to see some output by simply enabling the service.

If I'm missing a step I would appreciate knowing what.

### Steps to reproduce
Add services.rsyslogd.enable = true; to your configuration.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.70, NixOS, 18.09beta408.b853e73d528 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09pre148742.945a24db1ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47130
