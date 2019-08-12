From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32loader: init at 0.5.0
Date: Mon, 12 Aug 2019 01:13:08 +0000
Message-ID: <66497.rc312764184@nixpkgs.nixlore.dev>
In-Reply-To: <66497.patch.42e55dbe9a5b@nixpkgs.nixlore.dev>
References: <66497@nixpkgs.nixlore.dev> <66497.patch.42e55dbe9a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66497#discussion_r312764184
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stm32loader/default.nix b/pkgs/development/python-modules/stm32loader/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1w6jg4dcyz6si6dcyx727sxi75wnl0j89xkiwqmsw286s1y8ijjw";
> +  };
> +
> +  propagatedBuildInputs = [ progress pyserial ];
> +
> +  meta = with lib; {
> +    description = "Flash firmware to STM32 microcontrollers in Python";
> +    homepage = https://github.com/florisla/stm32loader;

```suggestion
    homepage = https://github.com/florisla/stm32loader;
    changelog = "https://github.com/florisla/stm32loader/blob/v${version}/CHANGELOG.md";
```
