From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.16.0 -> 1.18.0
Date: Tue, 23 Apr 2019 05:43:06 +0000
Message-ID: <60060.rc277524426@nixpkgs.nixlore.dev>
In-Reply-To: <60060.rc277510601@nixpkgs.nixlore.dev>
References: <60060@nixpkgs.nixlore.dev> <60060.rc277510601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60060#discussion_r277524426
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/fix-paths.patch b/pkgs/tools/networking/network-manager/fix-paths.patch
> @@ -63,4 +65,3 @@
>   	g_ptr_array_add (argv, "--use-blacklist");
>   	g_ptr_array_add (argv, (char *) arg1);
>   
> - 	va_start (ap, arg1);

Oh I see what you mean now, man that's confusing! Thanks for pointing that out :man_facepalming:
