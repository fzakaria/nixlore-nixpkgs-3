From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Mon, 30 Jan 2017 09:30:38 +0000
Message-ID: <19663.c276015425@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-276015425
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome progress!

Note that in https://github.com/NixOS/nixpkgs/pull/21808 sway will be updated, which might result in unexpected things after the merge.

I would vote for an `options.services.graphics.xserver` option, keeping `options.services.xserver` to be backwards compatible.
But sure, this is another issue and should be discussed elsewhere.
