From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 02:41:07 +0000
Message-ID: <61253.rc401324207@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401324207
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "0.22.1";
>    # UnboundLocalError: local variable 'message' referenced before assignment
>    disabled = stdenv.isi686;  # https://github.com/scikit-learn/scikit-learn/issues/5534
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "eb9b8ebf59eddd8b96366428238ab27d05a19e89c5516ce294abc35cea75d003";
> +    sha256 = "sha256:0z9b44mdiqfnd7nrxw6g2x0gq32pygi70p2li1si0i621wrjbvji";

```suggestion
    sha256 = "0z9b44mdiqfnd7nrxw6g2x0gq32pygi70p2li1si0i621wrjbvji";
```
