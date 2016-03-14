From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove upstart layer
Date: Mon, 14 Mar 2016 19:49:12 +0000
Message-ID: <12198.c196494636@nixpkgs.nixlore.dev>
In-Reply-To: <12198@nixpkgs.nixlore.dev>
References: <12198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12198#issuecomment-196494636
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I faced this issue today, and the release notes where quite unhelpful on how one should transliterate the `jobs` attribute set into the `systemd.services`.  Could we improve the release notes to include examples, and potentially link to external documentation?

For example, I noticed that the `daemonType` option does not exists anymore, but there is not documentation to highlight how I should rewrite my module.

```
The option `systemd.services.ircSession.daemonType' defined in `/nix/store/6s6q20ylbsk519ra33yvifx3f5qh9539-nixos-16.09pre78286.0bf8a1a/nixos/nixpkgs/nixos/modules/rename.nix' does not exist.
```
