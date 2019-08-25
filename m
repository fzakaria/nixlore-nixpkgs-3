From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sun, 25 Aug 2019 10:10:11 +0000
Message-ID: <67357.rc317391135@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317391135
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      rev = "567346818c0d4d697773cf66d925fdb031e15668";
> +      sha256 = "0ngqlh2cw5grx2lg7xj8baz6p55gfhq4caggxkb4pxlg817pwbpa";
> +    };
> +  });
> +
> +in mkDerivation rec {
> +  pname = "sdrangel";
> +  version = "4.11.7";

```suggestion
  version = "4.11.7";
  
  src = fetchFromGitHub {
```
