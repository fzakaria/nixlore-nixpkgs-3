From: "a-h" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Tue, 14 Jul 2020 12:49:23 +0000
Message-ID: <56348.c658160074@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-658160074
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebuilt my environment with a `nix-channel --update` then a `darwin-rebuild switch` and I'm now able to build the Go code I couldn't before. Thanks!
