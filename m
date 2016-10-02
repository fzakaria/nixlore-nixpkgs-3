From: "JorgeMartinezPizarro" <JorgeMartinezPizarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Sun, 02 Oct 2016 12:05:10 +0000
Message-ID: <19073.rc81469031@nixpkgs.nixlore.dev>
In-Reply-To: <19073.rc81445976@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.rc81445976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81469031
X-GitHub-Login: JorgeMartinezPizarro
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

Yes, I confirm it
