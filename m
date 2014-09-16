From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 18:52:57 +0000
Message-ID: <4107.c55794333@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-55794333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: what about this: fetch\* remains insecure but we do _not_ use it to update hashes (i.e. it doesn't print what hash it computed). Instead it can e.g. print nix-prefetch\* command with the URL filled in or something, so people can fetch it securely...
