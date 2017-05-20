From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Sat, 20 May 2017 11:28:13 +0000
Message-ID: <25852.rc117607743@nixpkgs.nixlore.dev>
In-Reply-To: <25852.patch.9126c91b6d2e@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev> <25852.patch.9126c91b6d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#discussion_r117607743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/Gemfile b/pkgs/applications/networking/instant-messengers/mikutter/Gemfile
> @@ -0,0 +1,37 @@
> +alias __source_distinct__ source

That file would be smaller if mikutter would had a gemspec. Than something like `./pkgs/tools/security/metasploit` would be possible.
