From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Mon, 15 Feb 2016 23:38:54 +0000
Message-ID: <12924.c184441757@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-184441757
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The WIP is here: https://github.com/colemickens/nixpkgs/commit/03effaa946a2f1d9c5563f7cb7caf482b9b6ab1b

Still suspect problem is here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-deps#L24
