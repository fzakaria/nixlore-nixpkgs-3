From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Fri, 05 Oct 2018 16:25:40 +0000
Message-ID: <47519.rc223065937@nixpkgs.nixlore.dev>
In-Reply-To: <47519.rc221544574@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev> <47519.rc221544574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r223065937
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/gemset.nix b/pkgs/development/tools/vagrant/gemset.nix
> @@ -404,7 +404,7 @@
>      source = {
>        fetchSubmodules = false;
>        rev = "9413ab298407114528766efefd1fb1ff24589636";
> -      sha256 = "1z77m3p6x82hipa7y4i71zafy0rdfajw2vhqdxczjmrlwp0pvisl";
> +      sha256 = "0mb0cxrbnvdwcppvvcjawcasndpkc0qc11n5x64fd1avzdi928ss";

No idea, backed this out.
