From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add checkConfig
Date: Mon, 18 Nov 2019 14:12:43 +0000
Message-ID: <73534.c555031863@nixpkgs.nixlore.dev>
In-Reply-To: <73534@nixpkgs.nixlore.dev>
References: <73534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73534#issuecomment-555031863
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see much with a quick grep. I only really found `nix.checkConfig`, which is a nicer name for the same thing. The other alternative that comes to mind is to _always_ ignore errors in the config, or skip checking completely. This would make the module slightly worse and less safe for current users, but one day can be improved again when (if?) upstream produces the appropriate tools
