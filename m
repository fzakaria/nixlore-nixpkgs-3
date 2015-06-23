From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termite sets unknown TERM variable
Date: Tue, 23 Jun 2015 21:59:58 +0000
Message-ID: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Termite sets the TERM variable to xterm-termite. There is a terminfo definition in `~/.nix-profile/share/terminfo` but apparently no program looks there. The TERMINFO_PATH variable is unset.

I'm using plain Nix on Linux. Programs installed via Nix also cannot find the terminfo definition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8473
