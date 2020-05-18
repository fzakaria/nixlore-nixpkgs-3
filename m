From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModemManager should set --filter-policy to STRICT
Date: Mon, 18 May 2020 20:38:33 +0000
Message-ID: <88089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've been [told by upstream](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/issues/212#note_502831) that we should consider passing `--filter-policy=STRICT` to our `ModemManager.service` unit.

**Additional context**
See https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/issues/212

ping @worldofpeace @Mic92 @jtojnar @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88089
