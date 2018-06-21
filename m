From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell:_make_generic_builder_follow_compiler?= =?utf-8?q?=E2=80=99s_shared_config?=
Date: Thu, 21 Jun 2018 16:15:32 +0000
Message-ID: <42311.c399160408@nixpkgs.nixlore.dev>
In-Reply-To: <42311@nixpkgs.nixlore.dev>
References: <42311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42311#issuecomment-399160408
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should it?

My understanding is that if your compiler wasn't compiled with "enableShared", setting "enableSharedLibraries" to true, will break things.
