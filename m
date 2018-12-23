From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.19.2 -> 2.20.1
Date: Sun, 23 Dec 2018 20:12:02 +0000
Message-ID: <52575.c449660746@nixpkgs.nixlore.dev>
In-Reply-To: <52575@nixpkgs.nixlore.dev>
References: <52575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52575#issuecomment-449660746
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* helpers: see adjusted patch
* gettext-poison: see commits re:git-sh-i18n: it seems to work if we leave it alone, including updating patch to apply-- I'm unclear what this was ever intended to accomplish so perhaps there are use cases impacted by this not caught by git's tests (perhaps NixOS-specific?).
