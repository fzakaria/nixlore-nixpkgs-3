From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Sat, 13 Mar 2021 11:36:00 +0000
Message-ID: <86706.rc593740024@nixpkgs.nixlore.dev>
In-Reply-To: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r593740024
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "francescmm";
> +    repo = "GitQlient";
> +    rev = "v${version}";
> +    sha256 = "048mmwx0nv7sb2cpwl1h8wqb4q7dcnkrrmhvq08yznylgdcgkgs1";
> +    fetchSubmodules = true;

```suggestion
    sha256 = "1j3mlf1yqfnm509pjvhfba754algrj94m15fxx61xkqdwkp611wz";
```
