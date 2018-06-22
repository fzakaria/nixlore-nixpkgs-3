From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell:_make_generic_builder_follow_compiler?= =?utf-8?q?=E2=80=99s_shared_config?=
Date: Fri, 22 Jun 2018 15:17:16 +0000
Message-ID: <42311.c399477496@nixpkgs.nixlore.dev>
In-Reply-To: <42311@nixpkgs.nixlore.dev>
References: <42311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42311#issuecomment-399477496
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, a change we could make is flip the `or false` to `or true` in case people forget the passthru, or just remove it altogether to require people to so-annotate their custom compilers.

I do see how a missing attribute causing static builds is a subtle and not-declarative-in-spirit default.
