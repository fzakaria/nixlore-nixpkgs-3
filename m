From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] babashka: 0.0.71 -> 0.0.78
Date: Fri, 03 Apr 2020 10:14:28 +0000
Message-ID: <83776.c608353044@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776#issuecomment-608353044
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like to see the latest babashka in NixOS, I would like to propose the following:

I resubmit a new PR, basically re-doing #83886 with the, I think, proper location of `pkgs/development/interpreters/clojure/babashka.nix`, based on master. I would use this PR's meta.description and meta.longDescription.

This PR has all its commits removed sans adding @bhougland18 to the maintainer list which can get merged then.
Then I will add @DerGuteMoritz, @bhougland18 & myself to the maintainers of this package in my new PR, so we can all keep an eye on new releases, graalvm updates affecting the package, etc.

Can we agree on this course of action @AndersonTorres and @bhougland18?
