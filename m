From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: init at 0.8.3
Date: Tue, 29 Oct 2019 02:51:21 +0000
Message-ID: <72209.rc339874632@nixpkgs.nixlore.dev>
In-Reply-To: <72209.patch.77e84850862c@nixpkgs.nixlore.dev>
References: <72209@nixpkgs.nixlore.dev> <72209.patch.77e84850862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72209#discussion_r339874632
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/melonDS/default.nix b/pkgs/misc/emulators/melonDS/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "melonDS";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Arisotura";
> +    repo = "melonDS";

```suggestion
    repo = "${pname}";
```
