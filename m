From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Wed, 25 Dec 2019 12:29:06 +0000
Message-ID: <76484.c568894199@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-568894199
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC they are also doing some profile based optimizations and not just LTO. We can probably dig that out of their source trees or the build logs..

e.g. here is a log of an x86_64-linux optimized build: https://firefox-ci-tc.services.mozilla.com/tasks/X7r7t9OyTBWrJZ31Kg3itg/runs/0/logs/https%3A%2F%2Ffirefox-ci-tc.services.mozilla.com%2Fapi%2Fqueue%2Fv1%2Ftask%2FX7r7t9OyTBWrJZ31Kg3itg%2Fruns%2F0%2Fartifacts%2Fpublic%2Flogs%2Flive.log
