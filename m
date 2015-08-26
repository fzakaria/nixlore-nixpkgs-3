From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Wed, 26 Aug 2015 11:53:55 +0000
Message-ID: <9453.c134962931@nixpkgs.nixlore.dev>
In-Reply-To: <9453@nixpkgs.nixlore.dev>
References: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453#issuecomment-134962931
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, I'm sure you're right but my point was just that Firefox won't open more than 6 connections to the same server (persistent or not). Ideally the perl script should reuse reconnections in the downloader script (using "Keep Alive" in HTTP 1.1), but that's a further optimization and not what I'm proposing here.
