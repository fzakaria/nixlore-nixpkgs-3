From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Sun, 05 Feb 2017 23:15:01 +0000
Message-ID: <20484.c277558382@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-277558382
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude well, the difference is which programs you use the system one on. With the pure one, we get to have a pure(r) `ruby`, `vim`, etc., and only the things that are impure for other reasons (i.e., need other impure frameworks) turn impure with CF as well.

It might still not be worth the pain, but I wouldn't cast them as quite the same thing.
