From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt: build with -pipe for some amount of parallelism
Date: Fri, 06 Nov 2015 12:32:43 +0000
Message-ID: <7277.c154397914@nixpkgs.nixlore.dev>
In-Reply-To: <7277@nixpkgs.nixlore.dev>
References: <7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7277#issuecomment-154397914
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Yes, I think this would benefit us. Would it be a bigger benefit to put it in `stdenv`'s `NIX_CFLAGS`?
