From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/php fpm
Date: Tue, 04 Mar 2014 16:07:10 +0000
Message-ID: <487.c36640552@nixpkgs.nixlore.dev>
In-Reply-To: <487@nixpkgs.nixlore.dev>
References: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487#issuecomment-36640552
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving the config files alone (which absolutely belong in the nixos directory, not nixpkgs), but the expression building PHP differs in more than the source, a quick look shows for example `(lib.optionalAttrs (true_version == "5.2.17")`. Regardless, this is the policy for now and unless you can convince @edolstra otherwise this simply won't be merged.
