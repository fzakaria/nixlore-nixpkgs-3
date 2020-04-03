From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Fri, 03 Apr 2020 04:05:06 +0000
Message-ID: <83905.rc402725256@nixpkgs.nixlore.dev>
In-Reply-To: <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev> <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#discussion_r402725256
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [
> +    cmake
> +    zeromq
> +    cppzmq
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/CERT-Polska/ursadb;

```suggestion
    homepage = "https://github.com/CERT-Polska/ursadb";
```
