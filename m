From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 19:52:44 +0000
Message-ID: <35355.c367800647@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367800647
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this break existing configurations? Are people deleting the `do-not-touch` `stateVersion` from their configuration? If so, I'm okay with that and we should move forward.

I use and continuously update the same `configuration.nix` from around 7 years ago (and "reinstall" by simply copying system closure to a new HDD). My configuration does not contain such a line.
