From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 18 Dec 2018 16:54:21 +0000
Message-ID: <44086.r186168397@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#pullrequestreview-186168397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the service is okay but the package just seems more complicated than a package ought to be. Please move that stuff into the service.
Also, please add `meta.maintainers` to the new python packages.

PS: Sorry it's taking me so long to review this.
