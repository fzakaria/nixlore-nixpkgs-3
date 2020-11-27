From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:02:32 +0000
Message-ID: <82642.rc531701075@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.f3301f67894b@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.f3301f67894b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531701075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -649,6 +649,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      url = http://metadata.ftp-master.debian.org/changelogs/main/d/debianutils/debianutils_4.8.1_copyright;
>    };
>  
> +  stk = {

Please put this into a separate commit with the message ``licenses: add stk``.
