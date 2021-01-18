From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Mon, 18 Jan 2021 11:53:49 +0000
Message-ID: <65619.rc559513798@nixpkgs.nixlore.dev>
In-Reply-To: <65619.patch.479011b30148@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.patch.479011b30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r559513798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "quickbeam123";
> +    repo = "ls4";
> +    rev = "0293895817ede193277b321a38226abdfdf75bef";
> +    sha256 = "11j34qia9pb9jqfqggzpypi7y6bq7pdhx9pvl845n9cysc8zsdfj";
> +  };
> +
> +  meta = with gccStdenv.lib; {

```suggestion
  meta = with lib; {
```
