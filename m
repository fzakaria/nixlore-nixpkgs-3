From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Sun, 22 Mar 2020 02:45:05 +0000
Message-ID: <82305.rc396048460@nixpkgs.nixlore.dev>
In-Reply-To: <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev> <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#discussion_r396048460
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "amdvlk";
> +  version = "2020.Q1.2";
> +
> +  src = fetchRepoProject {
> +    name = "${pname}-src";
> +    manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
> +    rev = "refs/tags/v-${version}";
> +    sha256 = "0az9d0qn7h6529hviv17amafgl8193f9jhhzs4ba95fk63r3h4vc";

hash is incorrect, i got `0f1qmg7cqzaq766dja45bx834jxg0z295radb9kihwmd0lizs9a5`
