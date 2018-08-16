From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Thu, 16 Aug 2018 09:39:40 +0000
Message-ID: <45105.rc210534827@nixpkgs.nixlore.dev>
In-Reply-To: <45105.rc210530869@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev> <45105.rc210530869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#discussion_r210534827
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/set-soname.sh b/pkgs/build-support/setup-hooks/set-soname.sh
> @@ -0,0 +1,8 @@
> +[[ -z "$noAbsoluteSoname" ]] && fixupOutputHooks+=(_doAbsoluteSoname)

Done!
