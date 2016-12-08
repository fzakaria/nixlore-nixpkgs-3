From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Thu, 08 Dec 2016 14:19:28 +0000
Message-ID: <20959.c265750402@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265750402
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the workaround and for documenting it!

Could this snippet be put in the official gitlab service definition, so that it's built, tested, and cached? (and so gitlab works OOB regardless?)

Since the two ruby derivations would be largely identical (the ruby binary itself is a tiny 12K (!)), an optimized nix-store would make the cost minimal for non-PaX users.
