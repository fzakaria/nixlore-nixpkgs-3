From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Wed, 06 Feb 2019 08:11:55 +0000
Message-ID: <53327.c460934978@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327#issuecomment-460934978
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What’s the status of this? Is it related to that recent change: <https://github.com/NixOS/nixpkgs/pull/55053/commits/c6f8f8d98de092f6e6540822849dee994f41dde5>?

Note that you should use `attrs ? name` to test whether the `name` argument is given.
