From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages: add php packages
Date: Wed, 15 May 2019 17:58:19 +0000
Message-ID: <61466.c492759054@nixpkgs.nixlore.dev>
In-Reply-To: <61466@nixpkgs.nixlore.dev>
References: <61466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61466#issuecomment-492759054
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't see the need for: https://github.com/NixOS/nixpkgs/pull/61466/commits/02a5410e9526aacc86b261b88668c929a0c0339b

Because it adds more complexity than needed. And if you want to override libcouchbase, you can do it by on overlay or possibly using overrideAttrs.
