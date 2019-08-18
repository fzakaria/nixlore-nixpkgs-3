From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Clarify wireless examples
Date: Sun, 18 Aug 2019 18:26:12 +0000
Message-ID: <66652.rc314996768@nixpkgs.nixlore.dev>
In-Reply-To: <66652.patch.cce7486deb2b@nixpkgs.nixlore.dev>
References: <66652@nixpkgs.nixlore.dev> <66652.patch.cce7486deb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66652#discussion_r314996768
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
> @@ -19,10 +19,13 @@
> [...]
> +  echelon = {                # SSID with no spaces or special characters
>      psk = "abcdefgh";
>    };
> -  "free.wifi" = {};
> +  "echelon's AP" = {         # SSID with spaces and/or special characters
> +    psk = "ijklmnop";
> +  };
> +  freeWiFi = {};             # An example of how to configure open SSIDs

```suggestion
  freeWiFi = {};             # Public wireless network
```
