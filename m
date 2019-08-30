From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [19.03] gitlab 12.1.6 -> 2.2.3
Date: Fri, 30 Aug 2019 19:37:14 +0000
Message-ID: <67773.rc319650640@nixpkgs.nixlore.dev>
In-Reply-To: <67773.rc319585625@nixpkgs.nixlore.dev>
References: <67773@nixpkgs.nixlore.dev> <67773.rc319585625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67773#discussion_r319650640
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "8.8.1";
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "gitlab-workhorse";
>      rev = "v${version}";
> -    sha256 = "1zlngc498hnzbxwdjn3ymr0xwrnfgnzzhn9lyf37yfbjl8x28n3z";
> +    sha256 = "02a1z2nky31acd17q2n4pi4jkbkr6x6frfi6qlcsmfza0x0kzpc0";

looks like that's a no.... gitlab expression only supports linux. Now I'm curious as to why ofborg tried to instantiate it...
