From: "shahrukh330" <shahrukh330@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 11:08:09 +0000
Message-ID: <70055.rc329998868@nixpkgs.nixlore.dev>
In-Reply-To: <70055.rc329724070@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.rc329724070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r329998868
X-GitHub-Login: shahrukh330
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = true;
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ requests boto six urllib3 inflection];
> +
> +  meta = with lib; {
> +    description = "A Python module that provides the tools you need to authenticate with, and use the Qubole Data Service API";
> +    homepage = https://github.com/qubole/qds-sdk-py;

Done.
