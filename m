From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechatScripts.weechat-matrix: init at unstable-2019-11-10
Date: Fri, 15 Nov 2019 17:05:49 +0000
Message-ID: <73460.rc346922984@nixpkgs.nixlore.dev>
In-Reply-To: <73460.patch.75062beaf246@nixpkgs.nixlore.dev>
References: <73460@nixpkgs.nixlore.dev> <73460.patch.75062beaf246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73460#discussion_r346922984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "0pq5i6ks3pck2kq9m4p3pw9hbvkzs27xkyv68mjnfc6chp2g2mg9";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'python-olm>=3.1.0' ""
> +  '';
> +

extra newline
```suggestion
```
