From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is failing
Date: Mon, 27 Mar 2017 07:03:03 +0000
Message-ID: <24245.c289370252@nixpkgs.nixlore.dev>
In-Reply-To: <24245@nixpkgs.nixlore.dev>
References: <24245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24245#issuecomment-289370252
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted https://github.com/NixOS/nixpkgs/pull/23880 in 50cce50143c8395738702e735c682e4afd965f1c to un-break the function.
