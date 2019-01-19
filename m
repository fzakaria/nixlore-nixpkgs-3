From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-manager: 0.7.3.1 -> 0.7.4.1
Date: Sat, 19 Jan 2019 18:56:30 +0000
Message-ID: <54272.c455805917@nixpkgs.nixlore.dev>
In-Reply-To: <54272@nixpkgs.nixlore.dev>
References: <54272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54272#issuecomment-455805917
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I've never used meson before.
> 
> I've tried using meson, but I've got some errors/warnings:
> 
> ```
> lib/unicode/meson.build:23: WARNING: Passed invalid keyword argument "copy".
> WARNING: This will become a hard error in the future.
> lib/unicode/meson.build:23:0: ERROR:  Configure_file must have either "configuration" or "command".
> ```
> 
> ```
> WARNING: Unknown command line options: "auto_features"
> This will become a hard error in a future Meson release.
> ```

I couldn't reproduce. I've made these changes in https://github.com/NixOS/nixpkgs/pull/54272/commits/baa4b0ca57bcafce50930cf5e03a472b89f5f8de
