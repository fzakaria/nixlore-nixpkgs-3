From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 0.17.1
Date: Sat, 21 May 2016 03:52:28 +0000
Message-ID: <15572.c220756752@nixpkgs.nixlore.dev>
In-Reply-To: <15572@nixpkgs.nixlore.dev>
References: <15572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15572#issuecomment-220756752
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this by using it to build dub I have not been able to run the resulting application in my test environment, when running `dub fetch dcd` compiled with this ldc it just throws a segmentation fault.

I am trying to resolve the issue and if I can soon I will add the commits to fix it but if not I will close this PR and #15574 until I fix this.

Can anyone test to confirm my results? My test environment is not the best, nix single user setup and sometimes things don't go as expected.
