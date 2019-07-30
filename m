From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 72: ffmpeg-4.1.3: 2 advisories
Date: Tue, 30 Jul 2019 09:46:02 +0000
Message-ID: <64656.c516348207@nixpkgs.nixlore.dev>
In-Reply-To: <64656@nixpkgs.nixlore.dev>
References: <64656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64656#issuecomment-516348207
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building 4.1.4 seems to work when removing the [`--enable-hardcoded-tables` flag](https://github.com/NixOS/nixpkgs/blob/70503758fb4b37107953dfb03ad7c0cf36ad0435/pkgs/development/libraries/ffmpeg/generic.nix#L95), at least on darwin (see also https://github.com/varenc/homebrew-ffmpeg/pull/34).
