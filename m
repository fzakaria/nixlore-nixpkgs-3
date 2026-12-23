From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai-disk-usage: init at 2.2.1-unstable-2026-10-09
Date: Wed, 23 Dec 2026 22:18:42 +0000
Message-ID: <590588.c8011013843@nixpkgs.nixlore.dev>
In-Reply-To: <590588@nixpkgs.nixlore.dev>
References: <590588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590588#issuecomment-8011013843
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223221842.r4jzo0C3X4by6F6M4OAygmPSQMPwjE7DZ19vrLR-DXI@z>

> To disambiguate the name, I'd recommend something that helps identify the app function/purpose (eg. `bonsai-disk-usage`) rather than a descriptor of it's interface (I say this purely on a practical basis - I'm not aware of specific "official" disambiguation guidelines).

I agree with your recommendation, and I will do the necessary edits, thanks for the feedback.

> Besides the repo having no tags/releases, I couldn't find "2.2.1" mentioned anywhere in the repo's files... where does this "2.2.1" come from? Specifically, does it come from upstream (eg. because if you run `bonsai --version` it prints `2.2.1`), or from some other party that's packaging the app (eg. for the AUR)?

The version number is coming from the AUR where the package is bundled directly by the original upstream maintainer, I asked for clearification and was told that 2.2.1 is the current version number (https://github.com/orrnithogalum/bonsai/issues/5)

> Anyway, according to the [guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning) the version should be `2.2.1-unstable-2026-12-20` (with the date of the revision used in the package instead of today's, of course) or, if `2.2.1` doesn't come from upstream, `0-unstable-2026-12-20`.

I will also do those edits, again thanks for the feedback :)
