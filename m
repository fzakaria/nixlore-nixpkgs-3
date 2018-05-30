From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-ui: fix build
Date: Wed, 30 May 2018 02:05:42 +0000
Message-ID: <41239.rc191624548@nixpkgs.nixlore.dev>
In-Reply-To: <41239.patch.473f40070012@nixpkgs.nixlore.dev>
References: <41239@nixpkgs.nixlore.dev> <41239.patch.473f40070012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41239#discussion_r191624548
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/ui-lock.patch b/pkgs/servers/consul/ui-lock.patch
> @@ -0,0 +1,44 @@
> +diff --git a/ui/Gemfile.lock b/ui/Gemfile.lock

Why this patch instead of updating https://github.com/NixOS/nixpkgs/blob/deeeb5002c1ca27ca685e191f659e11f5ff01f4f/pkgs/servers/consul/gemset.nix with `bundix`?
