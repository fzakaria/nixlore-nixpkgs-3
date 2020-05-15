From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimshot: init at 2020-05-08
Date: Fri, 15 May 2020 11:37:36 +0000
Message-ID: <87831.rc425742955@nixpkgs.nixlore.dev>
In-Reply-To: <87831.rc425704379@nixpkgs.nixlore.dev>
References: <87831@nixpkgs.nixlore.dev> <87831.rc425704379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87831#discussion_r425742955
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grimshot/default.nix b/pkgs/tools/graphics/grimshot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # after sway-1.5 this may be switched to sway-unwrapped.src
> +  src = fetchFromGitHub {
> +    owner = "swaywm";
> +    repo = "sway";
> +    # latest change to contrib/grimshot*
> +    rev = "b1d08db5f5112ab562f89564825e3e791b0682c4";
> +    sha256 = "1j9wk2m79grhjxyx8fzgcza0virlkansl2fvlvjszk526i0igri6";
> +  };

i suppose i could switch to downloading just the 2 files i'm using
