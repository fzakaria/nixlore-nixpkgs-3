From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 17:00:08 +0000
Message-ID: <36669.c371873817@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371873817
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Yes, it could still happen. Your machine could have nix built with a different version of nixpkgs, or outside of nixpkgs altogether, or hydra's could. But it's less likely with this fix.
