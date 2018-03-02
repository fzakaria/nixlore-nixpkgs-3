From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: init at 1.0.8
Date: Fri, 02 Mar 2018 14:21:08 +0000
Message-ID: <35494.c369933236@nixpkgs.nixlore.dev>
In-Reply-To: <35494@nixpkgs.nixlore.dev>
References: <35494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35494#issuecomment-369933236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35494&attempt_id=a5b97484-07c3-4eea-b605-a6c9c5a529d2)

Partial log (click to expand)
```
checking for egrep... /nix/store/5q6mgrw5a1qh0i548y93gs8ibsnhabbd-gnugrep-3.1/bin/grep -E
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking for GNU gettext in libc... no
checking for iconv... no, consider installing GNU libiconv
checking for GNU gettext in libintl... no
checking whether to use NLS... no
checking for sdl-config... /nix/store/yjrwwp6ixic2w6m9zkdhjp1kb6dx7b52-SDL-1.2.15-dev/bin/sdl-config
building of '/nix/store/b2kzi54x9fhyqxisv9fc1ndz4b23rd7a-gnujump-1.0.8.drv' timed out after 1800 seconds
error: build of '/nix/store/b2kzi54x9fhyqxisv9fc1ndz4b23rd7a-gnujump-1.0.8.drv' failed
```
