From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: don't propagate frameworks
Date: Mon, 08 Jan 2018 19:21:12 +0000
Message-ID: <33153.c356068102@nixpkgs.nixlore.dev>
In-Reply-To: <33153@nixpkgs.nixlore.dev>
References: <33153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33153#issuecomment-356068102
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mickk-on-cpp Don't think I've seen extra quoting like this before for wrappers [mercurial/default.nix](https://github.com/LnL7/nixpkgs/blob/b3facac2cd6785a61f2eb30f5f7334ee30ee50e9/pkgs/applications/version-management/mercurial/default.nix#L38-L39). Should be safe to remove if you look at other usages of [wrapProgram](https://search.nix.gsc.io/?q=wrapProgram).
