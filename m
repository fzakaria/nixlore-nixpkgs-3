From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quicklisp Packaging: ql-to-nix.lisp generates invalid attribute names
Date: Sun, 18 Aug 2019 12:47:03 +0000
Message-ID: <25074.c522319213@nixpkgs.nixlore.dev>
In-Reply-To: <25074@nixpkgs.nixlore.dev>
References: <25074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25074#issuecomment-522319213
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the regexp in the issue is still too permissive (we also escape `+` as `_plus_` now); but apparently the attribute names are now safe.
