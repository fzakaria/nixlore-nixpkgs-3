From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 20:38:16 +0000
Message-ID: <2982.c46361867@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46361867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, any idea which commit causes the issue? The gcc bump, or something from the grsecurity branch? (I'm thinking of reverting it conditionally on platform, if it's caused by not too complicated change.)
