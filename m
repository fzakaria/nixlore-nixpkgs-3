From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Mon, 03 Feb 2020 15:42:02 +0000
Message-ID: <78897.rc374175666@nixpkgs.nixlore.dev>
In-Reply-To: <78897.rc373271630@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev> <78897.rc373271630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r374175666
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bodono";
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # need to choose commit manually, untagged
> +    sha256 = "01ghvyylxql7jvdcwy65wf7y5qykqyqkbysy402zfhgmm9dxizgv";
> +    fetchSubmodules = true;

Thanks for the help & examples. I'll commit the above and try to get the code/build working. ^scs version might be due to not having #78896 (SCS bump) in your branch?
