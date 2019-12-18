From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dune: init at 2.1.0
Date: Wed, 18 Dec 2019 18:07:11 +0000
Message-ID: <74261.c567145880@nixpkgs.nixlore.dev>
In-Reply-To: <74261@nixpkgs.nixlore.dev>
References: <74261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74261#issuecomment-567145880
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> dune 2 is a major version bump, a there are multiple packages which still haven't been migrated, for instance, janestreet packages.

In theory, Dune 2 shouldn't break Dune projects which set the Dune language version to a lower version than 2.0. However, it does break the projects that have not migrated to Dune from jbuilder. Did you find examples beyond this? If yes, it could be interesting to look into them more closely and possibly report the issues to Dune developers.

In any case, this PR LGTM (in full, including the version bumps) and I'm in favor of merging it as-is now (without splitting).
