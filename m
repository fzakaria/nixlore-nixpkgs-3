From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 10:06:33 +0000
Message-ID: <82753.c599984825@nixpkgs.nixlore.dev>
In-Reply-To: <82753@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#issuecomment-599984825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I'm still unsure of the way of handling the storage directory and the config file
> > 
> > 
> > Don’t do either in the package — the NixOS module should handle those.
> 
> What I ment are both of the symlinks one pointing to etc, and one pointing to /var/lib

The symlinks in the derivation look fine to me.
