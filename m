From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: Dont copy sources to $out
Date: Wed, 11 Jul 2018 09:35:21 +0000
Message-ID: <43328.c404107583@nixpkgs.nixlore.dev>
In-Reply-To: <43328@nixpkgs.nixlore.dev>
References: <43328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404107583
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was meant for Go packages to depend on each other, but this was never realized. I think it is good to remove sources from `$out`.

This should be checked with `nox-review`.
