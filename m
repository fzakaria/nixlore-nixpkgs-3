From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed typo.
Date: Tue, 24 Nov 2015 06:56:47 +0000
Message-ID: <11218.c159172565@nixpkgs.nixlore.dev>
In-Reply-To: <11218@nixpkgs.nixlore.dev>
References: <11218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11218#issuecomment-159172565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you think these dollars were typos? Names with dollar are meant to expand to a list of phases and the rest are individual phase names. It corresponds to https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L799
