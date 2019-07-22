From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klystrack: init at 1.7.6
Date: Mon, 22 Jul 2019 13:05:36 +0000
Message-ID: <65236.rc305833979@nixpkgs.nixlore.dev>
In-Reply-To: <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
References: <65236@nixpkgs.nixlore.dev> <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65236#discussion_r305833979
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "klystrack";
> +  version = "1.7.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "kometbomb";
> +    repo = "klystrack";
> +    rev = "${version}";

```suggestion
    rev = version;
```
