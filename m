From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 19:46:43 +0000
Message-ID: <43133.rc211015168@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc210913447@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc210913447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r211015168
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/oauth.nix b/pkgs/development/libraries/gsignond/plugins/oauth.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "accounts-sso";
> +    repo = "gsignond-plugin-oa";
> +    rev = "43fee492ef84533ea2282a161b2695e0a95eb186";
> +    sha256 = "00khg6fh2gmi8iz068dmdzj7mfg4jzay628r1z46iqbzhkq8ny7w";
> +  };
> +
> +  nativeBuildInputs = [
> +    check

Right, they are only added with `doCheck = true`
