From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set TZ environment variable?
Date: Tue, 21 Feb 2017 18:45:40 +0000
Message-ID: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The TZ environment variable was disabled in #1463, but apparently this has performance implications: 

https://blog.packagecloud.io/eng/2017/02/21/set-environment-variable-save-thousands-of-system-calls/

https://news.ycombinator.com/item?id=13697555

### Steps to reproduce

See the first link above.

## Technical details

* System: 16.09.git.bf4312a (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.git.bf4312a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23053
