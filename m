From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cleanup maintainer script gnome.sh
Date: Sun, 19 Mar 2017 14:03:40 +0000
Message-ID: <23750.rc106807303@nixpkgs.nixlore.dev>
In-Reply-To: <23750.rc106787708@nixpkgs.nixlore.dev>
References: <23750@nixpkgs.nixlore.dev> <23750.rc106787708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23750#discussion_r106807303
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/gnome.sh b/maintainers/scripts/gnome.sh
> @@ -170,23 +170,23 @@ if [ "$action" == "update-all" ]; then
> [...]
> +      update_project "$project" "$majorVersion"
>        echo >&2
>      fi
>    done
>  else
> -  project="$2"
> -  majorVersion="$3"
> +  project=$2

Can you prove that? (This is a rhetorical question, since your statement is false.)
