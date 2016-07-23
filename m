From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Sat, 23 Jul 2016 22:17:08 +0000
Message-ID: <10450.c234743696@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-234743696
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch No, not solved currently. But we need feedback from the Idris folks (@edwinb ?) on whether it's desired to have the compile time path to `gmp` passed from Idris itself or if we should wrap it ourselves.
