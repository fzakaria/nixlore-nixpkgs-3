From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 18:14:20 +0000
Message-ID: <20670.c264249420@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#issuecomment-264249420
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @LnL7 got your points guys. But nix expressions for such packages look similar. Perhaps adding new ones may be somehow simplified? I.e. using single file or whatever.

> for me there's no difference between an unfree derivation that targets linux or darwin

The difference is that on Linux you need to care about dependencies, but on Darwin they are bundled in case of .app programs, so the role of package manager is not very significant in that case
