From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: mark as insecure
Date: Sun, 26 Feb 2017 21:59:09 +0000
Message-ID: <23225.c282591409@nixpkgs.nixlore.dev>
In-Reply-To: <23225@nixpkgs.nixlore.dev>
References: <23225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23225#issuecomment-282591409
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I suppose it would be good for the output to indicate the list isn't exhaustive. It is parto f why I called it _known_ vulnerabilities, so it isn't exhaustive. How could we say this clearer?

```
➜  nixpkgs git:(master) nix-build . -A webkitgtk24x                                                           ~/projects/nixpkgs
error: Package ‘webkitgtk-2.4.11’ in ‘/home/grahamc/projects/nixpkgs/pkgs/development/libraries/webkitgtk/2.4.nix:21’ is marked as insecure, refusing to evaluate.


Known issues:

 - WSA-2017-0002
 - WSA-2017-0001
 - WSA-2016-0006
 - WSA-2016-0005
 - WSA-2016-0004
```
