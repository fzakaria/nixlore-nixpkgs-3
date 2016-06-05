From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 05 Jun 2016 05:32:32 +0000
Message-ID: <9250.c223794252@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-223794252
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 I made a pr against your branch that fixes the lowest-hanging fruit for code duplication by symlinking a few files that are bit-for-bit copies

https://github.com/ts468/nixpkgs/pull/1

the three new files that I observed which are very similar but not identical to existing files are

eval-config.nix
nixpkgs.nix
systemd-unit-options.nix

but I didn't touch those here for simplicity
