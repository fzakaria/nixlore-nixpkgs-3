From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai-disk-usage: init at 2.2.1-unstable-2026-10-09
Date: Sun, 20 Dec 2026 11:57:14 +0000
Message-ID: <590588.c7886254740@nixpkgs.nixlore.dev>
In-Reply-To: <590588@nixpkgs.nixlore.dev>
References: <590588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590588#issuecomment-7886254740
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220115714.NU3ZpxG717eDNrNK9oky7C6-0IQIjjaqIgsuuHhY8Og@z>

To disambiguate the name, I'd recommend something that helps identify the app function/purpose (eg. `bonsai-disk-usage`) rather than a descriptor of it's interface (I say this purely on a practical basis - I'm not aware of specific "official" disambiguation guidelines).

I'm not familiar with what the current `bonsai` does (package description say "Finite State Machine structured as a tree"), but if at some point they add a tui `bonsai-tui` becomes a bad name.

---

Besides the repo having no tags/releases, I couldn't find "2.2.1" mentioned anywhere in the repo's files... where does this "2.2.1" come from? Specifically, does it come from upstream (eg. because if you run `bonsai --version` it prints `2.2.1`), or from some other party that's packaging the app (eg. for the AUR)?

Anyway, according to the [guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning) the version should be `2.2.1-unstable-2026-12-20` (with the date of the revision used in the package instead of today's, of course) or, if `2.2.1` doesn't come from upstream, `0-unstable-2026-12-20`.
