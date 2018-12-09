From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: prune libtool files by default
Date: Sun, 09 Dec 2018 01:47:38 +0000
Message-ID: <51767.r182962585@nixpkgs.nixlore.dev>
In-Reply-To: <51767@nixpkgs.nixlore.dev>
References: <51767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51767#pullrequestreview-182962585
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!

Since it's already a mass rebuild, we could as well enable pruneLibtoolFiles by default. I don't expect any immediate effect, but it will make it easier to add new packages and will make it possible to unpropagate some otherwise private dependencies of existing packages.

Reviewed-by: orivej <orivej@users.noreply.github.com>
