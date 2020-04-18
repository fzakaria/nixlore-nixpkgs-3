From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Sat, 18 Apr 2020 17:24:47 +0000
Message-ID: <85368.c615907648@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-615907648
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I still don't think we need /srv by default. Maybe not, but it also does not really hurt to have it and I don't want to miss future changes that are applied to this file.
> I doesn't feel right to me that the systemd project should be deciding what directories exist on NixOS. What if they decide to start automatically creating /usr/lib?

We would patch this out for sure, but such a directory is likely in a new file rather than `home.conf`.
