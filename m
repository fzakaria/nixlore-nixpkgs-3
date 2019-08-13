From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: document meson variables
Date: Tue, 13 Aug 2019 16:47:40 +0000
Message-ID: <66147.c520914750@nixpkgs.nixlore.dev>
In-Reply-To: <66147@nixpkgs.nixlore.dev>
References: <66147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66147#issuecomment-520914750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, there's `mesonBuildType` :-)  I've been doing this via the usual `mesonFlags`, though I suppose it can be slightly confusing when the same option is supplied multiple times.
