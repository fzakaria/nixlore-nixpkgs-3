From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Sat, 13 Feb 2016 23:20:01 +0000
Message-ID: <12924.c183770635@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-183770635
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit impeded now because [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-deps#L24) is too strict and `cd`'s to `$src` to look for the `Cargo.lock`.
