From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 06:39:26 +0000
Message-ID: <9682.c332101221@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332101221
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - I then want my derivation to pattern match a range of versions.
>   - This is *not* current behavior.
>   - The current channel will provide a package with the greatest version number matched by the range provided that it has defined.
>
> What am I missing?

I might be misunderstanding or missing the point here (sorry), but what's the point of a range if it always returns the greatest version number?

If you mean like the greatest *compatible* version in the version range (whatever compatible means), I might be wrong, but from my understanding, nix doesn't really do any 'dependency management' like this where to attempts to choose a correct version. Instead, everything is declaratively specified/mapped, if that makes any sense.

> without renaming that package's files!

What do you mean package's files?
