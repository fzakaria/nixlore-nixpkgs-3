From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 19:49:19 +0000
Message-ID: <51066.c441773866@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066#issuecomment-441773866
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem seems to affect linux too: https://hydra.nixos.org/build/84945477/nixlog/1 so it might be best to turn it off for all platforms.
