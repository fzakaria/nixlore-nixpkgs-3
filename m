From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 15 May 2020 00:01:01 +0000
Message-ID: <86376.rc425493895@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc425254396@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc425254396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r425493895
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/documize-community/vendor.patch b/pkgs/servers/documize-community/vendor.patch
> @@ -0,0 +1,2392 @@
> +diff --git a/vendor/github.com/microcosm-cc/bluemonday/.coveralls.yml b/vendor/github.com/microcosm-cc/bluemonday/.coveralls.yml

Feel free to send a PR, everything that was manually patched was pretty gnarly.
