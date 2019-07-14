From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib: init at 1.4.0
Date: Sun, 14 Jul 2019 10:06:29 +0000
Message-ID: <64685.rc303236640@nixpkgs.nixlore.dev>
In-Reply-To: <64685.patch.93bd6a764fa7@nixpkgs.nixlore.dev>
References: <64685@nixpkgs.nixlore.dev> <64685.patch.93bd6a764fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64685#discussion_r303236640
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5516,6 +5516,11 @@
>      github = "vskilet";
>      name = "Victor SENE";
>    };
> +  vyorkin = {

Please separate this PR into 2 commits. The first commit should be adding yourself to maintainers list file, and the second being the derivation.
