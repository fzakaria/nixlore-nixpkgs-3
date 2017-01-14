From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC as a test case for complications with cross-compiling
Date: Sat, 14 Jan 2017 02:54:21 +0000
Message-ID: <21874.c272596388@nixpkgs.nixlore.dev>
In-Reply-To: <21874@nixpkgs.nixlore.dev>
References: <21874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21874#issuecomment-272596388
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A stop-gap hack is just to call the entire derivation, not just wrapper script, from https://github.com/Ericson2314/nixpkgs/blob/host-target/pkgs/top-level/build-wrappers.nix
