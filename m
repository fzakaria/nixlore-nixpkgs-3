From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Thu, 21 May 2020 16:15:41 +0000
Message-ID: <88136.c632184716@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-632184716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My `~/local/bin/youtube-dl` can take precedency above `/nix/store/<crazy-hash>-youtube-dl-<version>` without problems?

Some people consider this at the problem. For example your local youtube-dl could be incompatible for some reason with mpv, while the one bundled with nixpkgs is hopefully not as it is the version everyone tests mpv + youtube-dl with.
