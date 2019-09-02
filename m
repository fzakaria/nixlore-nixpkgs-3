From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 07:12:04 +0000
Message-ID: <60788.rc319830145@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319783087@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319783087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319830145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
> @@ -0,0 +1 @@
> +"v2.9.3"

There are some packages with and some without v in nixpkgs, depending on the upstream tags. In the case of mastodon the upstream tags include a v. If you still think it should be changed, please also change the update script to remove the v when updating the release.
