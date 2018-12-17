From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-changelog-generator: init at v1.14.3
Date: Mon, 17 Dec 2018 09:23:26 +0000
Message-ID: <52176.rc242072554@nixpkgs.nixlore.dev>
In-Reply-To: <52176.rc241945838@nixpkgs.nixlore.dev>
References: <52176@nixpkgs.nixlore.dev> <52176.rc241945838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52176#discussion_r242072554
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-changelog-generator/shell.nix b/pkgs/development/tools/github-changelog-generator/shell.nix
> @@ -0,0 +1,16 @@
> [...]
> +    libpcap
> +    postgresql
> +    libxml2
> +    libxslt
> +    pkgconfig
> +    bundix
> +  ];
> +}

hm I could not really find a guide line on how to package a ruby gem so I took a look a other packages like metasploit I figured I would include this, but yeah good point I will get rid of it
