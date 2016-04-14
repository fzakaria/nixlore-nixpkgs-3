From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport to 16.03: spotify: 1.0.26.125.g64dc8bc6-14 -> 1.0.27.71.g0a26e3b2-9
Date: Thu, 14 Apr 2016 13:39:24 +0000
Message-ID: <14689.c209946548@nixpkgs.nixlore.dev>
In-Reply-To: <14689@nixpkgs.nixlore.dev>
References: <14689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14689#issuecomment-209946548
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc The PR I made still does this: `ln -s ${openssl}/lib/libssl.so $libdir/libssl.so.1.0.0` but I would not be shocked if that was unnecessary.
