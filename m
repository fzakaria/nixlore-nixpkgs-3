From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt: build with -pipe for some amount of parallelism
Date: Thu, 09 Apr 2015 00:42:25 +0000
Message-ID: <7277.c91079003@nixpkgs.nixlore.dev>
In-Reply-To: <7277@nixpkgs.nixlore.dev>
References: <7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7277#issuecomment-91079003
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have we measured the memory usage impact of enabling `-pipe` by default in `nixpkgs`? I remember it being a by-default flag in Gentoo and Arch.
