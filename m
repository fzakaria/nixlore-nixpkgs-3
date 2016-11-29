From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: configure with more feature flags
Date: Tue, 29 Nov 2016 03:06:40 +0000
Message-ID: <18737.c263463884@nixpkgs.nixlore.dev>
In-Reply-To: <18737@nixpkgs.nixlore.dev>
References: <18737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18737#issuecomment-263463884
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, updated!

* Bumped to latest version
* All flags are optional
* No experimental flags are enabled by default
* Added JNI flag
* Removed schorr flag (which apparently no longer exists)
* Using `autoreconfHook` as suggested
