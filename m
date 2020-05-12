From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrpa: init at 2.3.0
Date: Tue, 12 May 2020 17:46:23 +0000
Message-ID: <87677.rc423919794@nixpkgs.nixlore.dev>
In-Reply-To: <87677.patch.4fbc7268bad9@nixpkgs.nixlore.dev>
References: <87677@nixpkgs.nixlore.dev> <87677.patch.4fbc7268bad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87677#discussion_r423919794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unrpa/default.nix b/pkgs/development/python-modules/unrpa/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0yl4qdwp3in170ks98qnldqz3r2iyzil5g1775ccg98qkh95s724";
> +  };
> +
> +  propagatedBuildInputs = [ uncompyle6 ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/Lattyware/unrpa;

rfc 45
```suggestion
    homepage = "https://github.com/Lattyware/unrpa";
```
