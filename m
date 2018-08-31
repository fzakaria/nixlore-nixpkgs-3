From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Fri, 31 Aug 2018 03:59:19 +0000
Message-ID: <45632.rc214239693@nixpkgs.nixlore.dev>
In-Reply-To: <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev> <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#discussion_r214239693
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "plas";
> +    repo = pname;
> +    #rev = version;
> +    rev = "a511d4539c532b6dddf6d7f1586d30e1ac35bd86";
> +    sha256 = "1s3pp97r6p3j81idglnml4faxryk7saszxmv3gys1agdfj75qczr";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ jedi pyserial tkinter

The formatting of this line is not like how these lists are typically formatted in nixpkgs.
