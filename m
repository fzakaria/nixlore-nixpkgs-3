From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nix on OS X 10.10 (Yosemite)
Date: Mon, 09 Jun 2014 22:51:52 +0000
Message-ID: <2812.c45554446@nixpkgs.nixlore.dev>
In-Reply-To: <2812@nixpkgs.nixlore.dev>
References: <2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2812#issuecomment-45554446
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I am still unable to compile. Here is `config.log` from libid3tag:

https://gist.github.com/lovek323/79f7c02e96a56b2537a4

When I fixed the error with `/lib/cpp` not being found (not sure why it was looking in the incorrect location), I got the following error:

https://gist.github.com/lovek323/861189133185d0efe7ef
