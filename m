From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 410.78 -> 415.25
Date: Thu, 22 Nov 2018 16:20:03 +0000
Message-ID: <50861.c441076389@nixpkgs.nixlore.dev>
In-Reply-To: <50861@nixpkgs.nixlore.dev>
References: <50861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50861#issuecomment-441076389
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`32/tls` and `tls` don't exist anymore, and the files inside of them don't seem to be anywhere else so I think it's safe to just remove them from the commands.

Tested using `nix-build -A linuxPackages_4_14.nvidia_x11 -A linuxPackages_4_18.nvidia_x11 -A linuxPackages_4_19.nvidia_x11 -A linuxPackages_4_4.nvidia_x11 -A linuxPackages_4_9.nvidia_x11`.
