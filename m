From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cpplint: init at 1.4.5
Date: Wed, 22 Jan 2020 08:11:07 +0000
Message-ID: <78252.rc369416288@nixpkgs.nixlore.dev>
In-Reply-To: <78252.patch.53825c0060d3@nixpkgs.nixlore.dev>
References: <78252@nixpkgs.nixlore.dev> <78252.patch.53825c0060d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78252#discussion_r369416288
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpplint/default.nix b/pkgs/development/python-modules/cpplint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  
> +  checkInputs = [ pytestrunner pytest_4 pytestcov];
> +  
> +  meta = with lib; {
> +    description = "Automated checker to ensure C++ files follow Google's style guide";
> +    homepage = "https://github.com/cpplint/cpplint";
> +    license = licenses.bsd3;
> +

```suggestion
```
