From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: 2.0.016 -> 2.1.0
Date: Sun, 10 May 2020 18:50:21 +0000
Message-ID: <87269.rc422684167@nixpkgs.nixlore.dev>
In-Reply-To: <87269.rc422244797@nixpkgs.nixlore.dev>
References: <87269@nixpkgs.nixlore.dev> <87269.rc422244797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87269#discussion_r422684167
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playsound/default.nix b/pkgs/development/python-modules/playsound/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TaylorSMarks";
> +    repo = "playsound";
> +    rev = "907f1fe73375a2156f7e0900c4b42c0a60fa1d00";
> +    sha256 = "1fh3m115h0c57lj2pfhhqhmsh5awzblb7csi1xc5a6f6slhl059k";
> +  };
> +
> +  doCheck = false;

then my first paragraph you can disregard, second still applies
```
pythonImportsCheck = [ "playsound" ];
```
