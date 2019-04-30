From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 30 Apr 2019 15:49:56 +0000
Message-ID: <58834.rc279818131@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc279294702@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc279294702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r279818131
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -106,5 +106,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ cstrahan ma27 ];
> +    broken = true;

In fact I'm on of the maintainers of osquery, that's the original reason why I asked.
In the end @magenbluten is right, osquery is behind upstream by at least one minor. I tried to do the bump last month (hoping that this would solve several issues), but I faced some hard-to-solve erors back then. I hope that I have sufficient time soon to do the bump.
