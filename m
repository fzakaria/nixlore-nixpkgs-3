From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mahotas & imread
Date: Thu, 17 Dec 2015 09:36:25 +0000
Message-ID: <11699.c165396686@nixpkgs.nixlore.dev>
In-Reply-To: <11699@nixpkgs.nixlore.dev>
References: <11699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11699#issuecomment-165396686
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luispedro 
It seems there are some tests that fail when building mahotas on 32-bit system:
http://hydra.nixos.org/eval/1233470?filter=python&compare=1233391&full=#tabs-still-fail
