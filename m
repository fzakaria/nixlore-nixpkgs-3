From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.pysmt: init at 0.8.0
Date: Tue, 10 Sep 2019 17:26:15 +0000
Message-ID: <68422.rc322869099@nixpkgs.nixlore.dev>
In-Reply-To: <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev> <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422#discussion_r322869099
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "6ccac89f22052f0b12f3847382efe94d0fbda95f33978af29f4f3aee5ef0e270";
> +  };
> +
> +  # very long tests
> +  doCheck = false;
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with lib; {
```
