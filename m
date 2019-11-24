From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sun, 24 Nov 2019 23:54:59 +0000
Message-ID: <73957.rc349957599@nixpkgs.nixlore.dev>
In-Reply-To: <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r349957599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tvraman";
> +    repo = "emacspeak";
> +    rev = version;
> +    sha256 = "043mn3rr48gx2mi4rnkcvp09fwhs88yyqcszavkzvvd57mh4vd0h";
> +  };
> +
> +  nativeBuildInputs = [rsync gnused] ;

```suggestion
  nativeBuildInputs = [ rsync gnused ] ;
```
