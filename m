From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Sat, 01 Oct 2016 08:10:28 +0000
Message-ID: <19073.rc81445976@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81445976
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "bge-3.1";
> +
> +  meta = {
> +    description = "A blockchain analysis server";
> +    longDescription = "Bitcoin Graph Explorer is a live bitcoin blockchain analysis server including a REST API. It is written in Scala.";
> +    homepage = "https://bitcoinprivacy.net";
> +    maintainers =  with maintainers; [ jorgemartinezpizarro stefanwouldgo ];

@jorgemartinezpizarro, could you please confirm you want to maintain the Nix package?
