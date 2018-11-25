From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskus: 0.4.0 -> 0.5.0
Date: Sun, 25 Nov 2018 13:39:32 +0000
Message-ID: <51023.rc236073659@nixpkgs.nixlore.dev>
In-Reply-To: <51023.patch.31ca56e0e9fb@nixpkgs.nixlore.dev>
References: <51023@nixpkgs.nixlore.dev> <51023.patch.31ca56e0e9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51023#discussion_r236073659
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diskus/default.nix b/pkgs/tools/misc/diskus/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "sharkdp";
>      repo = "diskus";
> -    rev = "cf4a5e0dc5bf3daedabe4b25343e7eb6238930c0";
> -    sha256 = "1w5fnpwdsfaca2177qn0clf8j7zwgzhdckjdl2zdbs5qrdwdqrd2";
> +    rev = "071be5a57b03a29479d7add7b34590e1d8c9a84d";

```suggestion
    rev = "v${version}";
```
