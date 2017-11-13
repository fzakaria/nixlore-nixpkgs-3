From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl: Broken with 4.14 kernels
Date: Mon, 13 Nov 2017 18:10:55 +0000
Message-ID: <31615.c344007092@nixpkgs.nixlore.dev>
In-Reply-To: <31615@nixpkgs.nixlore.dev>
References: <31615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31615#issuecomment-344007092
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It builds fine but errors out with an "unresolved symbol" error message when you are actually trying to use it.

I intend to track the issue and remove the broken attribute as soon as a fix has landed upstream.
