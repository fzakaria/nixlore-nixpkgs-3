From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul-ui: fix build
Date: Wed, 30 May 2018 03:46:40 +0000
Message-ID: <41239.rc191635474@nixpkgs.nixlore.dev>
In-Reply-To: <41239.rc191624548@nixpkgs.nixlore.dev>
References: <41239@nixpkgs.nixlore.dev> <41239.rc191624548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41239#discussion_r191635474
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/ui-lock.patch b/pkgs/servers/consul/ui-lock.patch
> @@ -0,0 +1,44 @@
> +diff --git a/ui/Gemfile.lock b/ui/Gemfile.lock

@nh2 I added a [commit](https://github.com/NixOS/nixpkgs/pull/41239/commits/473f40070012b4d94613205889aa579fc71d5508) that patches out the bundler check|install|exec and it works without having to patch the lockfile
