From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 19.5.0 -> 19.10.0
Date: Sun, 03 Nov 2019 13:06:26 +0000
Message-ID: <72660.c549134940@nixpkgs.nixlore.dev>
In-Reply-To: <72660@nixpkgs.nixlore.dev>
References: <72660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72660#issuecomment-549134940
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first launch it complains that 
> mplayer/mpw couldn't be launched. Check path to mplayer/mpv in the settings

~~I guess `mplayer` should be added as a default to buildInputs? It wouldn't prevent users to switch to mpv if available~~
