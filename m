From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yubico-client: init at 1.10.0
Date: Wed, 06 Feb 2019 23:56:09 +0000
Message-ID: <54973.rc254501060@nixpkgs.nixlore.dev>
In-Reply-To: <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
References: <54973@nixpkgs.nixlore.dev> <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54973#discussion_r254501060
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # pypi package missing test_utils and github releases is behind
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "verifying Yubico OTPs based on the validation protocol version 2.0";

```suggestion
    description = "Verifying Yubico OTPs based on the validation protocol version 2.0";
```
