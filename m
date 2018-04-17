From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall service: respect marks in rpfilter
Date: Tue, 17 Apr 2018 23:06:14 +0000
Message-ID: <39054.rc182267863@nixpkgs.nixlore.dev>
In-Reply-To: <39054.rc182267702@nixpkgs.nixlore.dev>
References: <39054@nixpkgs.nixlore.dev> <39054.rc182267702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39054#discussion_r182267863
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -123,7 +123,7 @@ let
>        # Perform a reverse-path test to refuse spoofers
>        # For now, we just drop, as the raw table doesn't have a log-refuse yet

Yeah, I thought of getting rid of it too -- will do.
