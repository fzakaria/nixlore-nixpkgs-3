From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Emacs packages got broken with 17.03
Date: Sun, 02 Apr 2017 13:08:58 +0000
Message-ID: <24540.c290985382@nixpkgs.nixlore.dev>
In-Reply-To: <24540@nixpkgs.nixlore.dev>
References: <24540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24540#issuecomment-290985382
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regard to the sha issue with `font-lock+.el`---I think this is just an inherent conflict between melpa being willing to get code off of emacswiki.org, and nix's desire for stable identifiers---if you look at the sha on `master`, it matches what is expected, but it only dates back to 2017-03-02.

@ttuegel should we update the sha in the `font-lock+.el` expression for the release?
