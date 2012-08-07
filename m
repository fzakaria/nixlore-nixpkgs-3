From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Install libffmpegsumo.so.
Date: Tue, 07 Aug 2012 17:25:52 +0000
Message-ID: <91.c7560485@nixpkgs.nixlore.dev>
In-Reply-To: <91@nixpkgs.nixlore.dev>
References: <91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91#issuecomment-7560485
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your speedy fix!

And about ffmpeg: how about adding the new version, instead of upgrading?

On Tue, Aug 7, 2012 at 7:09 PM, aszlig notifications@github.com wrote:

> This caused HTML5 video to not work because this shared library is loaded
> at runtime.
> 
> Unfortunately we can't use system ffmpeg yet, because upgrading would
> break builds of other packages, and it would result in a copy of ffmpeg
> 
> ## laying around aswell, so we can defer this until we have fixed ffmpeg.
> 
> You can merge this Pull Request by running:
> 
>   git pull https://github.com/aszlig/nixpkgs chromium-ffmpeg-fix
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/91
> Commit Summary
> - chromium: Install libffmpegsumo.so.
> 
> File Changes
> - _M_ pkgs/applications/networking/browsers/chromium/default.nix (1)
> 
> Patch Links
> - https://github.com/NixOS/nixpkgs/pull/91.patch
> - https://github.com/NixOS/nixpkgs/pull/91.diff
>   
>   —
>   Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/91.
