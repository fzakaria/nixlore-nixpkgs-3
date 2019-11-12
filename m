From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: Deduplicate `preConfigure` and `configureFlags`
Date: Tue, 12 Nov 2019 21:04:48 +0000
Message-ID: <73181.c553113645@nixpkgs.nixlore.dev>
In-Reply-To: <73181@nixpkgs.nixlore.dev>
References: <73181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73181#issuecomment-553113645
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was because the MinGW change I also backported depends on it. I need that in turn for https://github.com/NixOS/nix/pull/3185, since Nix is CI'd against stable nixpkgs.
