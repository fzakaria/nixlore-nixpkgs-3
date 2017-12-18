From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 18 Dec 2017 19:40:07 +0000
Message-ID: <32516.c352536026@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352536026
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to then `./connect-to-mainnet` to run the node; you will then need to run the Daedalus electron app separately, which will connect to it. I was able to build a Linux release of the daedalus front-end application and then patchelf it so it would run on my NixOS; @cleverca22 had a simpler approach which was to get the pre-built Javascript from the MacOS application, then run it with a NixOS electron executable.
