From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove configurable Java support in browsers, or comment that it does not work?
Date: Wed, 14 Oct 2020 14:27:03 +0000
Message-ID: <84909.c708439923@nixpkgs.nixlore.dev>
In-Reply-To: <84909@nixpkgs.nixlore.dev>
References: <84909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84909#issuecomment-708439923
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Firefox

I think Java applet support is now completely gone. https://github.com/NixOS/nixpkgs/blob/0b8799ecaaf0dc6b4c11583a3c96ca5b40fcfdfb/pkgs/applications/networking/browsers/firefox/packages.nix has Firefox ESR 78 which has no support.

So I think we should update the wiki articles to reflect that.

@xaverdh has removed the misleading attributes in PR #85307 for Firefox.

@danbst Would you be up for updating the wiki to share your exact current workaround that uses old nixpkgs? I imagine there are more legacy banking users that would appreciate it.

## Chromium

@gebner You udated the `jre` argument to Chromium in https://github.com/NixOS/nixpkgs/commit/705ecdc1927b5523f6e728f1418af8cfb0eceb88, do you know if it actually still works?
