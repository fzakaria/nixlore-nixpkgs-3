From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Wed, 19 Aug 2015 12:37:43 +0000
Message-ID: <8502.c132576305@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-132576305
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazon requested some more recent info:
- ClientIP Address
- dig resolver-identity.cloudfront.net
- curl -v https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null (or some other asset from your distribution)
- MTR to your CloudFront distribution (let run for a few hundred samples)
