From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-interactive-rebase-tool: init
Date: Sun, 02 Feb 2020 08:11:35 +0000
Message-ID: <79078.c581109886@nixpkgs.nixlore.dev>
In-Reply-To: <79078@nixpkgs.nixlore.dev>
References: <79078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79078#issuecomment-581109886
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Hmm. How do I tell whether or not sandboxing is working? Wouldn't the `--option sandbox true` have enabled it?

I tried adding `build-use-sandbox=true` to my `~/.config/nix/nix.conf` and tried building again, but that didn't seem to change anything (note that I'm still building from my terminal). I'm not sure whether I need to restart my Nix daemon to get a different result.
