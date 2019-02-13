From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Wed, 13 Feb 2019 13:55:29 +0000
Message-ID: <51870.c463207535@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-463207535
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Thanks for trying to help. Your instructions do not work on my system.

In `configuration.nix`:
>  extra = import (
>         fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz
>       ) {  config.allowUnfree = true; };
>

and then
`environment.systemPackages = [ <snip> extra.google-chrome <snip> ];`

does not result in the version you said would exist. (I still get some version 72)

Am I doing something wrong?
