From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Mon, 10 Dec 2018 02:04:53 +0000
Message-ID: <51731.rc240068435@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240031679@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240031679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240068435
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotstatuschecker/default.nix b/pkgs/development/python-modules/robotstatuschecker/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = ''
> +    ${python.interpreter} test/run.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool for checking that Robot Framework test cases have expected statuses and log messages";
> +    homepage = https://github.com/robotframework/statuschecker;
> +    license = licenses.mit;

you are right! fixed thanks!
