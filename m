From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebook2cw: init at 0.8.2
Date: Thu, 09 Nov 2017 13:32:52 +0000
Message-ID: <31416.rc149961139@nixpkgs.nixlore.dev>
In-Reply-To: <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
References: <31416@nixpkgs.nixlore.dev> <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31416#discussion_r149961139
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ebook2cw/configfile.patch b/pkgs/applications/misc/ebook2cw/configfile.patch
> @@ -0,0 +1,11 @@
> +--- ebook2cw.c	2017-11-08 19:52:58.298131348 -0700
> ++++ ebook2cw.c	2017-11-08 19:53:02.588231067 -0700
> +@@ -136,7 +136,7 @@
> + 	char isomap[256][4]; 		/* by these strings */
> + 	char utf8map[256][8];
> + 
> +-	char configfile[1025];
> ++	char configfile[2048];

I've asked upstream to cut a new version with this patch.
