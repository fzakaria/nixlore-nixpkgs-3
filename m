From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 17:01:06 +0000
Message-ID: <73461.rc346920997@nixpkgs.nixlore.dev>
In-Reply-To: <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346920997
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,49 @@
> +{
> +	pkgs,

Please indent with two spaces instead of a tab. Please have a look at other files in nixpkgs to understand what our style looks like.
