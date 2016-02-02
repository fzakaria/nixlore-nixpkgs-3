From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-size: nix-serve: include bzip2 on PATH
Date: Tue, 02 Feb 2016 17:14:32 +0000
Message-ID: <12771.c178694969@nixpkgs.nixlore.dev>
In-Reply-To: <12771@nixpkgs.nixlore.dev>
References: <12771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12771#issuecomment-178694969
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for clarification: this is what the closure-size branch currently uses for choosing what to install in the user environment: `pkg.bin or pkg.out or pkg`.
https://github.com/NixOS/nixpkgs/pull/12653 for the discussion on that.
