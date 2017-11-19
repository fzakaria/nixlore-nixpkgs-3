From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get sha256sum (or any other) of source archive?
Date: Sun, 19 Nov 2017 13:34:12 +0000
Message-ID: <31823.c345517330@nixpkgs.nixlore.dev>
In-Reply-To: <31823@nixpkgs.nixlore.dev>
References: <31823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31823#issuecomment-345517330
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the mismatch in this case is that Nix is computing the hash of the archive's contents not the archive itself.
