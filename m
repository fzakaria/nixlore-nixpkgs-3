From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Wed, 13 Nov 2019 22:17:25 +0000
Message-ID: <64998.rc346032675@nixpkgs.nixlore.dev>
In-Reply-To: <64998@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#discussion_r346032675
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4772,6 +4772,12 @@
>      githubId = 11016164;
>      name = "Fedor Pakhomov";
>    };
> +  pamplemousse = {

This was added in another commit, please drop it.

Easiest to use `rebase -i`
