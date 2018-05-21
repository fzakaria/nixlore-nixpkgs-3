From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimNox is outdated (from 2012), update or drop
Date: Mon, 21 May 2018 10:01:46 +0000
Message-ID: <40876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40876
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`vimNox` in master (at d9bdd77eb59079f1ebefb522325cf117ae575982) is built from a patched source tree for vim 7.3 from 2012 which was never updated. The resulting package's name is vim_configurable-8.1.0001 but it actually contains vim 7.3.315. Unfortuately there's no newer version for the source at the listed URL.

`vimNox` should either be updated or dropped from nixpkgs. Given that nobody has bothered to update it since 2012, I vote to drop it.

(This issue surfaced when #40749 removed the pin of `vim_configurable` to lua 5.1 and broke `vimNox` because the old vim 7.3 is incompatible with lua 5.2).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40876
