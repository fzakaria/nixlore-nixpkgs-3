From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systrayhelper: 0.0.4 -> 0.0.5
Date: Tue, 22 Jan 2019 13:56:32 +0000
Message-ID: <51652.c456407674@nixpkgs.nixlore.dev>
In-Reply-To: <51652@nixpkgs.nixlore.dev>
References: <51652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51652#issuecomment-456407674
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi sorry, yes/no. this mostly got dragged behind. I pushed a rebased and cleaned up version.

I moved the commented stuff to export test video recordings into the override.nix in the source of the project to unclutter this one.

Also removed the deps.nix file since this uses vendored dependencies.
