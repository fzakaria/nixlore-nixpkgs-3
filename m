From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agenda: init at 1.0.12
Date: Wed, 29 Jan 2020 15:59:47 +0000
Message-ID: <78723.rc372472236@nixpkgs.nixlore.dev>
In-Reply-To: <78723.patch.008eb7cb75b8@nixpkgs.nixlore.dev>
References: <78723@nixpkgs.nixlore.dev> <78723.patch.008eb7cb75b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78723#discussion_r372472236
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/agenda/default.nix b/pkgs/applications/office/agenda/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "agenda";
> +  version = "1.0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "dahenson";
> +    repo = "agenda";

```suggestion
    repo = pname;
```
