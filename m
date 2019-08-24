From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm256cc: init at 1.0.5
Date: Sat, 24 Aug 2019 18:40:50 +0000
Message-ID: <67403.rc317371114@nixpkgs.nixlore.dev>
In-Reply-To: <67403.patch.5cc3c3a399cb@nixpkgs.nixlore.dev>
References: <67403@nixpkgs.nixlore.dev> <67403.patch.5cc3c3a399cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67403#discussion_r317371114
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cm256cc/default.nix b/pkgs/development/libraries/cm256cc/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "cm256cc";
> +  version = "1.0.5";
> +  src = fetchFromGitHub {
> +    owner = "f4exb";
> +    repo = "cm256cc";
> +    rev = "f21e8bc1e9afdb0b28672743dcec111aec1d32d9";
> +    sha256 = "1imxg9hxh92r8ip161980axavvx1sr321lw0g8rbza59s50sd17g";
> +  };

```suggestion
  };
  
```
