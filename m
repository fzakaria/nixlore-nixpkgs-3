From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wacomtablet kcm
Date: Sun, 15 Sep 2019 12:12:35 +0000
Message-ID: <68836.rc324459825@nixpkgs.nixlore.dev>
In-Reply-To: <68836.rc324459636@nixpkgs.nixlore.dev>
References: <68836@nixpkgs.nixlore.dev> <68836.rc324459636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68836#discussion_r324459825
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wacomtablet-kcm/default.nix b/pkgs/tools/misc/wacomtablet-kcm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +mkDerivation {
> +  name = "wacomtablet-kcm";
> +  version = "3.2.0";
> +  src = fetchurl {
> +    url = "mirror://kde/stable/wacomtablet/3.2.0/wacomtablet-3.2.0.tar.xz";
> +    sha256 = "197pwpl87gqlnza36bp68jvw8ww25znk08acmi8bpz7n84xfc368";
> +    name = "wacomtablet.3.2.0.tar.xz";

The `name` bit? It probably isn't necessary, just got copied and pasted from something which did require it.
