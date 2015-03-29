From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 02:24:50 +0000
Message-ID: <7047.c87342232@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87342232
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it successfully built with the above changes  and those in #7022 and #7023, but I discovered that the following also need to be disabled (for now) to get functional executables:
- `game-music-emu`
- `openjpeg_1`
- `vid-stab`
- `x265`
