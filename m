From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox lacks /share/applications/
Date: Sun, 13 Dec 2015 17:39:28 +0000
Message-ID: <11588.c164279494@nixpkgs.nixlore.dev>
In-Reply-To: <11588@nixpkgs.nixlore.dev>
References: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588#issuecomment-164279494
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also provide app.unwrapped for those who really want an unwrapped version

I am already doing this for other applications, such as [Clementine](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/clementine/default.nix#L94) and [SDDM](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/display-managers/sddm/default.nix#L70).

Whatever we are going to do, I think we should 1) standardize across Nixpkgs to the extent possible, and 2) document the choice in the Nixpkgs manual.
