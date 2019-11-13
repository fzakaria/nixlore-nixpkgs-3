From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Wed, 13 Nov 2019 07:56:59 +0000
Message-ID: <73282.rc345611207@nixpkgs.nixlore.dev>
In-Reply-To: <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev> <73282.patch.afebf1ee45ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#discussion_r345611207
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "BeyondTrust";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "081jm34sf488nwz5wzs55d6rxx3sv566x6p4h1yqcjaw36174m8v";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf automake libtool perl flex bison

```suggestion
    autoreconfHook perl flex bison
```
