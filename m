From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Fri, 23 Sep 2016 12:55:08 +0000
Message-ID: <18868.rc80238306@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80235311@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80235311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r80238306
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/fet-urls.sh b/pkgs/tools/security/enpass/fet-urls.sh
> @@ -0,0 +1,6 @@
> +get() {

the script currently fetches the apt metadata of that repository,
i'd like to factor it into a script that returns a nix dict with the real data
