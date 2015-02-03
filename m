From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake doesn't build on OS X 10.9 or 10.10
Date: Tue, 03 Feb 2015 19:14:23 +0000
Message-ID: <6122.c72714582@nixpkgs.nixlore.dev>
In-Reply-To: <6122@nixpkgs.nixlore.dev>
References: <6122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6122#issuecomment-72714582
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe might know what's up with this. In our darwin stdenv forks, we set `MACOSX_DEPLOYMENT_TARGET` and keep an empty `SDKROOT`. I don't know how well that will work with the impure stdenv in master though.
