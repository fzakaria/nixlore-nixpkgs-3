From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Tue, 07 May 2019 21:53:11 +0000
Message-ID: <61048.rc281844040@nixpkgs.nixlore.dev>
In-Reply-To: <61048.patch.ecafe8a7afe8@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev> <61048.patch.ecafe8a7afe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r281844040
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zmap/default.nix b/pkgs/tools/security/zmap/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ libjson json_c gmp libpcap ];
> +
> +  outputs = [ "out" "man" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://zmap.io/;
> +    license = licenses.asl20;
> +    description = "ZMap is a fast single packet network scanner designed for Internet-wide network surveys.";

```suggestion
    description = "Fast single packet network scanner designed for Internet-wide network surveys";
```
