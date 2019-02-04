From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 04 Feb 2019 09:03:57 +0000
Message-ID: <54978.rc253385949@nixpkgs.nixlore.dev>
In-Reply-To: <54978.rc252567266@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.rc252567266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r253385949
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
> @@ -0,0 +1,121 @@
> [...]
> +    \?)
> +      echo "Invalid option: -$OPTARG" >&2
> +      ;;
> +  esac
> +done
> +
> +# read returns a non-zero return code when it reaches EOF
> +# so disable the checks just for the 2 read

And maybe kill the comment?
