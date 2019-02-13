From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compiler-rt-7.0.1 fails to compile on darwin
Date: Wed, 13 Feb 2019 02:53:59 +0000
Message-ID: <55655.c463035694@nixpkgs.nixlore.dev>
In-Reply-To: <55655@nixpkgs.nixlore.dev>
References: <55655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55655#issuecomment-463035694
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a priority for me but it should be very similar to this patch:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/darwin-clock-gettime.patch
