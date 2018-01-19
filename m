From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 18:04:19 +0000
Message-ID: <33980.c359044057@nixpkgs.nixlore.dev>
In-Reply-To: <33980@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#issuecomment-359044057
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this helps here, but there is a [source tarball](https://github.com/alexcrichton/cargo-vendor/releases/download/0.1.13/cargo-vendor-src-0.1.13.tar.gz)  for cargo vendor on the [release](https://github.com/alexcrichton/cargo-vendor/releases) page that has all the dependencies vendored in.

It's called: `cargo-vendor-src-${version}.tar.gz`. The idea was to allow build cargo-vendor without requiering `cargo-vendor` to fetch the dependencies first.

The tarball is generated on every release automatically by CI. See https://github.com/alexcrichton/cargo-vendor/pull/51 for more details.
