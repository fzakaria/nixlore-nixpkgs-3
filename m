From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_2_6: init at 2.6.0
Date: Wed, 26 Dec 2018 14:35:53 +0000
Message-ID: <52860.rc244003567@nixpkgs.nixlore.dev>
In-Reply-To: <52860.rc243964841@nixpkgs.nixlore.dev>
References: <52860@nixpkgs.nixlore.dev> <52860.rc243964841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52860#discussion_r244003567
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
> @@ -16,4 +16,6 @@ rec {
>      "${patchSet}/patches/ruby/2.5/head/railsexpress/02-improve-gc-stats.patch"
>      "${patchSet}/patches/ruby/2.5/head/railsexpress/03-more-detailed-stacktrace.patch"
>    ];
> +  "2.6.0" = ops useRailsExpress [
> +  ];

I added a comment
FWIW I'm testing ruby 2.6 with a mid-size rails application and I haven't found any downside
