From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sun, 09 Dec 2018 00:13:58 +0000
Message-ID: <51731.rc240020263@nixpkgs.nixlore.dev>
In-Reply-To: <51731.patch.850b2592c35d@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.patch.850b2592c35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240020263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "106dl0qgf52wqk1xn4ghj7n2fjhaq0fh2wlnqn29aczbv5q581y3";
> +  };
> +
> +  propagatedBuildInputs = [ robotframework selenium ];
> +  checkInputs = [ mockito robotstatuschecker approvaltests ];
> +
> +  # Only execute Unit Tests.  Acceptance Tests require headlesschrome, currently

```suggestion
  # Only execute Unit Tests. Acceptance Tests require headlesschrome, currently
```
