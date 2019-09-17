From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpustat: init at 0.02.09
Date: Tue, 17 Sep 2019 03:18:14 +0000
Message-ID: <68917.c532041271@nixpkgs.nixlore.dev>
In-Reply-To: <68917@nixpkgs.nixlore.dev>
References: <68917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68917#issuecomment-532041271
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aye aye! o7

Pushed, kept pname/version together as AFAICT is the convention :).

On Mon, 16 Sep 2019 15:51:31 -0700, worldofpeace <notifications@github.com> wrote:
> worldofpeace commented on this pull request.
>
>
>
> > @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchurl, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cpustat";
> +  version = "0.02.09";
> +  src = fetchurl {
>
> please use whitespace between the attributes.
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/68917#pullrequestreview-288941379Non-text part: text/html
