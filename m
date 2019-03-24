From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: init at 3.1.0
Date: Sun, 24 Mar 2019 12:47:21 +0000
Message-ID: <58051.rc268432142@nixpkgs.nixlore.dev>
In-Reply-To: <58051.rc268415128@nixpkgs.nixlore.dev>
References: <58051@nixpkgs.nixlore.dev> <58051.rc268415128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58051#discussion_r268432142
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  # see: https://github.com/persepolisdm/persepolis/blob/3.1.0/setup.py#L130
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    aria
> +    libnotify

Done!
