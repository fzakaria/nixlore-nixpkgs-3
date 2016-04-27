From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98bin=E2=80=99_missing_when_upgrading_to_l?= =?utf-8?q?atest_unstable?=
Date: Wed, 27 Apr 2016 20:14:45 +0000
Message-ID: <15036.c215214197@nixpkgs.nixlore.dev>
In-Reply-To: <15036@nixpkgs.nixlore.dev>
References: <15036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15036#issuecomment-215214197
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so i nailed it down to this line in my config `(hunspellWithDicts (with hunspellDicts; [en-us en-gb-ise]))`, so the error is probably in pkgs/development/libraries/hunspell/wrapper.nix. I will look into it, when I find the time.
