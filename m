From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Wed, 02 Dec 2020 12:05:14 +0000
Message-ID: <82642.rc534116083@nixpkgs.nixlore.dev>
In-Reply-To: <82642.rc531701075@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.rc531701075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r534116083
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -649,6 +649,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      url = http://metadata.ftp-master.debian.org/changelogs/main/d/debianutils/debianutils_4.8.1_copyright;
>    };
>  
> +  stk = {

Thanks for the review.
All done.
