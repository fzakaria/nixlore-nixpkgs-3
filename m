From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Sun, 01 May 2022 21:49:58 +0000
Message-ID: <71689.c1114344073@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-1114344073
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be useful for anyone tracking this:

I added my expression to NUR to make the workaround slightly easier to use. If you follow [these instructions](https://github.com/nix-community/NUR#how-to-use) you should be able to use `pkgs.nur.repos.toonn.apps.firefox` as a firefox package in your config.

I use it with Home-Manager's Firefox module for configuration. I think the Nixpkgs Firefox package has ways to configure Firefox too using policies but this expression doesn't provide that.

_Originally posted by @toonn in https://github.com/NixOS/nixpkgs/issues/53979#issuecomment-886686019_
