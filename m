From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x3270: init at 4.0ga9
Date: Fri, 24 Apr 2020 01:51:34 +0000
Message-ID: <79072.rc414236063@nixpkgs.nixlore.dev>
In-Reply-To: <79072.rc413964114@nixpkgs.nixlore.dev>
References: <79072@nixpkgs.nixlore.dev> <79072.rc413964114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79072#discussion_r414236063
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/x3270/0001-strip-bin-prefix.patch b/pkgs/applications/misc/x3270/0001-strip-bin-prefix.patch
> @@ -0,0 +1,23 @@
> [...]
> +-	if [ ! -f $(notdir $^) ]; then /bin/cp $< $(notdir $^); fi
> ++	if [ ! -f $(notdir $^) ]; then cp $< $(notdir $^); fi
> + man:: x3270-script.man
> +-	if [ ! -f $(notdir $^) ]; then /bin/cp $< $(notdir $^); fi
> ++	if [ ! -f $(notdir $^) ]; then cp $< $(notdir $^); fi
> + man:: ibm_hosts.man
> +-	if [ ! -f $(notdir $^) ]; then /bin/cp $< $(notdir $^); fi
> ++	if [ ! -f $(notdir $^) ]; then cp $< $(notdir $^); fi

https://sourceforge.net/p/x3270/patches/4/
