From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Branding
Date: Sat, 12 Mar 2016 20:03:44 +0000
Message-ID: <13075.c195800807@nixpkgs.nixlore.dev>
In-Reply-To: <13075@nixpkgs.nixlore.dev>
References: <13075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13075#issuecomment-195800807
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you implying they are able to use the branding because they have Mozilla employees as contributors? I don't think that is true, neither do I think it is appropriate to just close this issue with such a nasty comment.

No, they enabled the branding because the license of the logo is fine now, and because they do respect the quality requirement mentioned by Mozilla.  Then as a side note, the Firefox package is maintained by Mozilla employee, on their spare time.

This requirement used to claim that if you were compiling your-self or making a custom version of Firefox, then you are not not supposed to use the branding.

Knowing that we still have the following hack:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/default.nix#L76

I still do not think we respect the quality requirement imposed by Mozilla.
