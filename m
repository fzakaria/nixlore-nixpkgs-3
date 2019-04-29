From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Mon, 29 Apr 2019 05:49:13 +0000
Message-ID: <60016.c487457740@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487457740
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xzfc thank you for your feedback.

Does it make the patch acceptable for you if it only passed through `NIX_CFLAGS_COMPILE`, `NIX_LDFLAGS`, and `NIX_CC_WRAPPER_*_TARGET_HOST`?

(with/without adding them to the DB like `$HOME`?)
