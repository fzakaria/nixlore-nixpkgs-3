From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Mon, 20 Feb 2017 11:16:49 +0000
Message-ID: <22948.c281053115@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-281053115
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 31ff2ac05792a5132ae87c968c35bd51419750d1 for the bump in nixpkgs and the cherry-picked commit: systemd/systemd@843d5baf6aad6c53fc00ea8d95d83209a4f92de1

But I don't think this actually is relevant to this issue, but I still haven't been able to reproduce it..
