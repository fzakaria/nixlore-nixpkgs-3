From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Sat, 02 Jan 2027 06:07:36 +0000
Message-ID: <607250.rc5121029392@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5121029392
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +    repo = "misterdownloadmanager";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Gkg4uNnQ7q0V7jtV/kG6fTowvBcS9koZmLYXpM/1bWM=";
> +  };
> +
> +  cargoHash = "sha256-uCIObl5ltonpX69V8GBNVTvsjrUmgE9zC60ThvEz3gw=";
> +
> +  patches = [

(line 88-99) The patch filenames are already descriptive, no need to add these comments.
