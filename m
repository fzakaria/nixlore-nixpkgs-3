From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Tue, 16 May 2017 13:50:21 +0000
Message-ID: <25585.c301788392@nixpkgs.nixlore.dev>
In-Reply-To: <25585@nixpkgs.nixlore.dev>
References: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585#issuecomment-301788392
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to say, it utilizes the fact that we run it with `--shrink-rpath` by default.
