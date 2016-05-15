From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: better support multiple hash types
Date: Sun, 15 May 2016 07:07:08 +0000
Message-ID: <15441.c219270179@nixpkgs.nixlore.dev>
In-Reply-To: <15441@nixpkgs.nixlore.dev>
References: <15441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15441#issuecomment-219270179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't follow this discussion and staged 26e8e3e654d439 for now, with the glibc security rebuild. I think the main incentive for sha512 was changes in Mozilla's releases https://github.com/NixOS/nix/issues/679 that made getting other hashes from them more difficult.
