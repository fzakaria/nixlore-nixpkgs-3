From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Mon, 31 Jul 2017 11:06:50 +0000
Message-ID: <27797.c319037399@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319037399
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the benefit is limited, but in cases of the function `fixedWidthString` which yes does belong in strings.nix but no doesn't have any business being "exported" by default to `lib.fixedWidthString`. This, and fewer important statements seems like all the benefit there is. Pretty anemic set of reasons.

I mostly put it up in case someone else had a convincing reason :)
