From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] General ruby improvements for vagrant from source
Date: Sun, 24 Dec 2017 13:51:15 +0000
Message-ID: <33014.rc158602616@nixpkgs.nixlore.dev>
In-Reply-To: <33014.patch.36f1bcbeb85d@nixpkgs.nixlore.dev>
References: <33014@nixpkgs.nixlore.dev> <33014.patch.36f1bcbeb85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33014#discussion_r158602616
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -41,7 +41,6 @@ lib.makeOverridable (
>  , patches ? []
>  , gemPath ? []
>  , dontStrip ? true
> -, remotes ? ["https://rubygems.org"]

couldn't that be kept for backward-compatibility?
