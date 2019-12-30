From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuir: init at 1.28.03
Date: Mon, 30 Dec 2019 14:33:22 +0000
Message-ID: <75817.rc362000722@nixpkgs.nixlore.dev>
In-Reply-To: <75817.patch.687e31c68880@nixpkgs.nixlore.dev>
References: <75817@nixpkgs.nixlore.dev> <75817.patch.687e31c68880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75817#discussion_r362000722
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuir/default.nix b/pkgs/applications/misc/tuir/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "tuir";
> +  version = "1.28.03";
> +
> +  src = fetchFromGitLab {
> +    owner = "ajak";
> +    repo = pname;
> +    rev = "16f45bacfb845fffdc7a0d3941c83ec6a06ae7e2";

Why not `rev = "v${version}";`?
