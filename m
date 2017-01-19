From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby source checksum mismatch on OS X
Date: Thu, 19 Jan 2017 05:21:36 +0000
Message-ID: <21963.c273684865@nixpkgs.nixlore.dev>
In-Reply-To: <21963@nixpkgs.nixlore.dev>
References: <21963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21963#issuecomment-273684865
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 
>I was preparing this here LnL7@baf28d3, but the build ran into another issue. http://hydra.nixos.org/eval/1322731?compare=trunk

I've had the same issue on my MacBook. Setting libuv.doCheck = false seems to fix it. Can't find anything online about it though.
