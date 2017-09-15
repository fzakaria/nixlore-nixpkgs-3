From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Fri, 15 Sep 2017 08:21:08 +0000
Message-ID: <29312.rc139089227@nixpkgs.nixlore.dev>
In-Reply-To: <29312.patch.0892235c85a7@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev> <29312.patch.0892235c85a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#discussion_r139089227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -346,41 +346,41 @@ in
> [...]
> -    version = "171.4456.1432"; /* updated by script */
> +    version = "171.4456.3271"; /* updated by script */
>      description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
>      license = stdenv.lib.licenses.unfree;
>      src = fetchurl {
> -      url = "https://download.jetbrains.com/resharper/Rider-RC-${version}.tar.gz";
> -      sha256 = "37bad69cdfcc4f297b2500a7bb673af7ef8f1fd45baa4eb2fa388d2c4bcb41ee"; /* updated by script */
> +      url = "https://download.jetbrains.com/resharper/JetBrains.Rider-${version}.tar.gz";

I get an 403 for this url: https://download.jetbrains.com/resharper/JetBrains.Rider-171.4456.3271.tar.gz
