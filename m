From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Mon, 03 Apr 2017 00:12:02 +0000
Message-ID: <24575.c291025193@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291025193
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I now understand what @dezgeg meant.

@dezgeg, where in nix(pkgs) is the `./.` bit implemented that turns `path/to/my/package1/./.` into `/nix/store/abc123abc123-package1`? I guess that's where I need to change things to get things stable.
