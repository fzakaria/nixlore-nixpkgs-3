From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorz: init at 1.0.3
Date: Sun, 16 Feb 2020 01:29:10 +0000
Message-ID: <80188.rc379867980@nixpkgs.nixlore.dev>
In-Reply-To: <80188.patch.b560a70c9442@nixpkgs.nixlore.dev>
References: <80188@nixpkgs.nixlore.dev> <80188.patch.b560a70c9442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80188#discussion_r379867980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorz/default.nix b/pkgs/tools/misc/colorz/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0ghd90lgplf051fs5n5bb42zffd3fqpgzkbv6bhjw7r8jqwgcky0";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ pillow scipy ];
> +
> +  meta = with lib; {
> +    description = "Color scheme generator";
> +    homepage = https://github.com/metakirby5/colorz;

```suggestion
    homepage = "https://github.com/metakirby5/colorz";
```
