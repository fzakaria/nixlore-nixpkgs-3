From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 16:47:50 +0000
Message-ID: <57859.rc266538606@nixpkgs.nixlore.dev>
In-Reply-To: <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266538606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    url = "https://github.com/Ulauncher/Ulauncher/releases/download/${version}/ulauncher_${version}.tar.gz";
> +    sha256 = "0494326s84nvyhblcghxzidp2qf0v0l61kyrf8a92qqryqnzmwip";
> +  };
> +
> +  nativeBuildInputs = with python27Packages; [
> +    dbus-python
> +    distutils_extra
> +    gobjectIntrospection

```suggestion
    gobject-introspection
```
