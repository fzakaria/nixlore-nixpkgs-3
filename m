From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing `vim_configurable.customize{...}` doesn't make vim's manpage available
Date: Thu, 06 Apr 2017 23:20:01 +0000
Message-ID: <24691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24691
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The wrapper only has `.../bin/vim`, so the corresponding `.../share/man/...` where `man` would check for manpages is absent.

### Steps to reproduce

* don't have regular vim installed
* install something like `vim_configurable.customize{name="vim"; vimrcConfig={};}`
* `man vim`

## Technical details

17.09pre104936.b0d07aa894

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24691
