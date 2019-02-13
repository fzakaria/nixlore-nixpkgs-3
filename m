From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: set BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 on Darwin
Date: Wed, 13 Feb 2019 14:31:38 +0000
Message-ID: <55582.c463220095@nixpkgs.nixlore.dev>
In-Reply-To: <55582@nixpkgs.nixlore.dev>
References: <55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55582#issuecomment-463220095
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you point me to documentation about why that variable is necessary and in which cases it has to be set?

I’ve [seen it in `rules_haskell`](https://github.com/tweag/rules_haskell/blob/e08bb91ef379b2215808f0cc60b6dfee30c09ac2/shell.nix#L6) but the linked issue is not very enlightening.
