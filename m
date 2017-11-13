From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 19:34:31 +0000
Message-ID: <31570.c344032127@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#issuecomment-344032127
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've swapped out the uses of `sed` for `substituteInPlace`. It fails for me in `nix-shell`, but the `nix-build` worked. This is apparently due to something wrong on my systems.
