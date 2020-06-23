From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Tue, 23 Jun 2020 11:00:02 +0000
Message-ID: <56348.c648071718@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-648071718
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PR to fix this CC override from the compilation process: https://github.com/NixOS/nixpkgs/pull/91347

This will bring Go to match the default behavior, so it will be as `env CC=clang go`
