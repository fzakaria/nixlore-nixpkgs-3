From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yubico-client: init at 1.10.0
Date: Thu, 31 Jan 2019 09:11:08 +0000
Message-ID: <54973.rc252584470@nixpkgs.nixlore.dev>
In-Reply-To: <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
References: <54973@nixpkgs.nixlore.dev> <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54973#discussion_r252584470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  checkInputs = [ python-dateutil pytz ];
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  meta = with lib; {
> +    description = "Python class for verifying Yubico One Time Passwords (OTPs) based on the validation protocol version 2.0";
> +    homepage = "https://github.com/Kami/python-yubico-client/";

```suggestion
    homepage = https://github.com/Kami/python-yubico-client/;
```
