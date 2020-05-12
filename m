From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Tue, 12 May 2020 22:50:39 +0000
Message-ID: <77834.c627641125@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-627641125
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the TLDR for GPU-specific stuff built with Nix on non-NixOS is either using nixGL, or setting `LD_LIBRARY_PATH` to make it find `libcuda.so.1` from Ubuntu.

There's not really another way to fix this, sorry.
