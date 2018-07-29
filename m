From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib headers are not linked in ~/.nix-profile/include.
Date: Sun, 29 Jul 2018 16:05:35 +0000
Message-ID: <44144.c408687674@nixpkgs.nixlore.dev>
In-Reply-To: <44144@nixpkgs.nixlore.dev>
References: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144#issuecomment-408687674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way things are designed, `nix-env` is suitable for set of programs to be used and `nix-shell` is a much better fit for "development environments" (getting headers, various env-vars set up, etc.)
