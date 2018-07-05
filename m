From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Thu, 05 Jul 2018 11:40:19 +0000
Message-ID: <42781.r134611509@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#pullrequestreview-134611509
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for the idea.

I don't mind if we break backward-compatibility so it could happen if `tag` is null. That also makes it clearer what happens if `tag` is specified, then it will override the default.
