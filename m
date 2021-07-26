From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile Firefox-64.0.2 on macos
Date: Mon, 26 Jul 2021 13:06:25 +0000
Message-ID: <53979.c886686019@nixpkgs.nixlore.dev>
In-Reply-To: <53979@nixpkgs.nixlore.dev>
References: <53979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53979#issuecomment-886686019
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added my expression to NUR to make the workaround slightly easier to use. If you follow [these instructions](https://github.com/nix-community/NUR#how-to-use) you should be able to use `pkgs.nur.repos.toonn.apps.firefox` as a firefox package in your config.

I use it with Home-Manager's Firefox module for configuration. I think the Nixpkgs Firefox package has ways to configure Firefox too using policies but this expression doesn't provide that.
