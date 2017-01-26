From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Thu, 26 Jan 2017 20:05:54 +0000
Message-ID: <22058.c275498187@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275498187
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy my goal is basically to be as close to 100% reproducible/auditable as I can be. the "https://nixos.org/nixpkgs-as-of.nix" thing would work except that it introduces an unhashed and unversioned middleman in all this. I could hash-check that but then I need to hash check the fetcher, and the actual version of nixpkgs I wanted, and then that ends up being more effort than the thing I was abstracting over.
