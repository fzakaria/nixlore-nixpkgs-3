From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swap not taken into account during a nixos-rebuild switch
Date: Tue, 20 Mar 2018 09:40:53 +0000
Message-ID: <37417.c374533690@nixpkgs.nixlore.dev>
In-Reply-To: <37417@nixpkgs.nixlore.dev>
References: <37417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37417#issuecomment-374533690
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: creating on a devtmpfs might not be the best idea. It times out so I moved the swap to /
