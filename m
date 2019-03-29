From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 23:47:39 +0000
Message-ID: <44505.c478181866@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-478181866
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.gvfs}/lib/gio/modules" ]; # lets PCManFM discover gvfs modules from https://nixos.wiki/wiki/Samba (that failed as all of this documentation on the wiki ) but perharps it covers me to see such bug. I should have a closer look at this.  btw there is a lot of bugs about gi around, i'm not confident the problem is from my derivation ... i've gvfs-1.36 for information.
