From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Sun, 12 Mar 2017 23:33:57 +0000
Message-ID: <23414.rc105572620@nixpkgs.nixlore.dev>
In-Reply-To: <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev> <23414.patch.d9f46aa58a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#discussion_r105572620
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,120 @@
> [...]
> +            usage
> +            exit 1
> +            ;;
> +    esac
> +done
> +shift $((OPTIND-1))
> +
> +SCRIPT_PATH=$(realpath "${BASH_SOURCE[0]}")

I'm not sure about putting this in a separate file.
