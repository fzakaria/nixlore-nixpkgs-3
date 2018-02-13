From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch urls of calibre package are not found
Date: Tue, 13 Feb 2018 19:32:54 +0000
Message-ID: <34848.c365378010@nixpkgs.nixlore.dev>
In-Reply-To: <34848@nixpkgs.nixlore.dev>
References: <34848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34848#issuecomment-365378010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dotlambda , are you using an outdated version of calibre? You are quoting [version 3.7.0](
https://github.com/NixOS/nixpkgs/blob/5db4e631bdabe17c3b76f541f529ab348628c99b/pkgs/applications/misc/calibre/default.nix#L8) and my local Calibre is 3.14 - while the master is [3.16](https://github.com/NixOS/nixpkgs/blob/596a03e002312b0c4c392d6722cdd0e485f24da9/pkgs/applications/misc/calibre/default.nix#L8). 

Try to update your local Nixpkgs channels, or use the unstable or the master branches, and return if something about these patches happens.
