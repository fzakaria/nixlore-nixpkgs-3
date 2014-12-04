From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Thu, 04 Dec 2014 12:32:22 +0000
Message-ID: <5194.c65625316@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65625316
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I tired with `includeUserConf = false`, but it doesn't seem to improve things. Here is a screenshot, so you can confirm if the rendering is indeed bad, or if it's just me not being used to it: http://i.imgur.com/MTsMDIW.png

Also, I get `error: substituter`download-from-binary-cache.pl' died unexpectedly` when I try to rebuild from you branch, so it'll take a little longer to try the options you mentioned.

EDIT: kde, by the way.
EDIT2: It seems a bit better (http://imgur.com/6ScjFyA) with the rendering option, but not the hinting one.
