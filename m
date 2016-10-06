From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Vivaldi_=E2=80=94_some_videos_do_not_play?=
Date: Thu, 06 Oct 2016 14:22:36 +0000
Message-ID: <19300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19300
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some videos do not play in Vivaldi, for example —
https://www.youtube.com/watch?v=eoIQmWd8LTQ
Is says —
Your browser does not currently recognise any of video formats available.

All is fine in chromium or firefox.
### Steps to reproduce

Just open this link —
https://www.youtube.com/watch?v=eoIQmWd8LTQ
in Vivaldi.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09.680.4e14fd5 (Flounder)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09.680.4e14fd5"
- Vivaldi version

1.3.551.30 (Stable channel) (64-bit)

P.S. It also would be nice to have a newer version of Vivaldi.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19300
