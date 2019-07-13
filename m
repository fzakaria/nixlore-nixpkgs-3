From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Sat, 13 Jul 2019 00:12:29 +0000
Message-ID: <56033.c511068960@nixpkgs.nixlore.dev>
In-Reply-To: <56033@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#issuecomment-511068960
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva While meddling with Tensorflow I noticed that the code that adds flags from environment variables isn't really needed - for example `NIX_LDFLAGS` just works (and is isn't even handled there). Maybe it makes a difference for different derivations? What did it fix for you?
