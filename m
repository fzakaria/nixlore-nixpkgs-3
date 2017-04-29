From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 19:49:58 +0000
Message-ID: <24733.c298190629@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298190629
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, current `master` doesn't apply `fix-debug.patch` to `firefox-esr-unwrapped`, proposed change does apply it, and `patch` complains that the patch has apparently been applied upstream.
