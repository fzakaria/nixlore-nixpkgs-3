From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 17:44:55 +0000
Message-ID: <29989.rc142035859@nixpkgs.nixlore.dev>
In-Reply-To: <29989.rc142035673@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.rc142035673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142035859
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/maintainers.nix b/lib/maintainers.nix
> @@ -287,6 +287,7 @@
>    joelmo = "Joel Moberg <joel.moberg@gmail.com>";
>    joelteon = "Joel Taylor <me@joelt.io>";
>    johbo = "Johannes Bornhold <johannes@bornhold.name>";
> +  johnmh = "John M. Harris, Jr. <johnmh@openblox.org>";

It has to be unique like this otherwise what if https://github.com/johnmh ever wants to maintain anything. Also it makes it easier to @ ping people.

I agree with the sentiment that needing a GitHub account is not great, but seeing as though to add a package to the official nixpkgs repository, you have to make a GitHub "pull request" adding it, which requires one to sign up to and use GitHub, I don't see *that much* of an issue here in requiring it. Might as well utilize GitHub handles if nixpkgs is hosted on GitHub in my opinion.
