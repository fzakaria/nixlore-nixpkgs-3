From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Thu, 30 Jun 2016 15:38:15 +0000
Message-ID: <16130.c229698066@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-229698066
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but without restricted mode evals aren't, and evals copy paths to the store. So I could do `echo ${/etc/passwd} > $out/look-here-is-hydras-etc-passwd` in my build command just fine without restricted mode.
