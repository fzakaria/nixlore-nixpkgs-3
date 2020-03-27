From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Fri, 27 Mar 2020 13:31:04 +0000
Message-ID: <83336.rc399265015@nixpkgs.nixlore.dev>
In-Reply-To: <83336.rc398943516@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.rc398943516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r399265015
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "fitnesstrax";
> +    rev = "fitnesstrax-0.1.0";
> +    sha256 = "1k6zhnbs0ggx7q0ig2abcnzprsgrychlpvsh6d36dw6mr8zpfkp7";
> +  };
> +
> +  buildInputs = [
> +    atk
> +    gnome2.pango

Yeah, doesn't appear that there's a new derivation. But since I don't use it directly, I don't so much notice.
