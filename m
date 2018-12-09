From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sun, 09 Dec 2018 10:27:55 +0000
Message-ID: <51731.rc240031442@nixpkgs.nixlore.dev>
In-Reply-To: <51731.patch.cf46e28f0ad9@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.patch.cf46e28f0ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240031442
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-selenium2library/default.nix b/pkgs/development/python-modules/robotframework-selenium2library/default.nix
> @@ -1,29 +1,22 @@
> [...]
>  
> -  propagatedBuildInputs = [ robotframework selenium docutils decorator ];
> +  propagatedBuildInputs = [ robotframework-seleniumlibrary ];
>  
>    meta = with stdenv.lib; {
>      description = "Web testing library for Robot Framework";
> -    homepage = http://robotframework.org/;
> +    homepage = https://github.com/robotframework/Selenium2Library;

:+1:
