From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Mon, 09 May 2016 03:05:53 +0000
Message-ID: <15096.c217767307@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217767307
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming is always complicated, that is too bad we don't have maintainers for each module yet, it would have be best to let them decide.

Does @edolstra and @nbp have any preference about how to name the kind of option that enable one or multiple choices in a list like this PR `windowManager.enable`, `displayManager.enable` or `desktopManager.enable` does?

So far the propositions are:
- `enable`
- `select`
- `enabled`
- `manager(s)`
