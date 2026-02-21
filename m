From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.1.0
Date: Sat, 21 Feb 2026 07:25:40 +0000
Message-ID: <492567.rc2835940183@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2835940183
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221072540.Z0i_C0fYT9jVQ_emMjLn_-OWgxpmE3wFFcfJ5M47JLU@z>

> diff --git a/pkgs/kde/misc/kraft/default.nix b/pkgs/kde/misc/kraft/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +mkKdeDerivation rec {
> +  pname = "kraft";
> +  version = "2.0.0";
> +  src = fetchFromGitHub {
> +    owner = "dragotin";
> +    repo = "kraft";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
