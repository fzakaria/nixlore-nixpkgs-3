From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Fri, 30 Aug 2019 10:00:53 +0000
Message-ID: <67749.rc319444089@nixpkgs.nixlore.dev>
In-Reply-To: <67749.patch.6b3947255c8c@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev> <67749.patch.6b3947255c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#discussion_r319444089
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetcli/default.nix b/pkgs/os-specific/linux/targetcli/default.nix
> @@ -2,17 +2,22 @@
> [...]
>      owner = "open-iscsi";
>      repo = "${pname}-fb";
>      rev = "v${version}";
> -    sha256 = "093dmwc5g6yz4cdgpbfszmc97i7nd286w4x447dvg22hvwvjwqhh";
> +    sha256 = "0xrvby63i39rvi778bnvnxacghaix63q72vzxdc3i87ji1ki58hc";
>    };
>  
>    propagatedBuildInputs = with python.pkgs; [ configshell rtslib ];

configshell and rtslib seem to also have gotten new releases, so they should probably be bumped as well.
