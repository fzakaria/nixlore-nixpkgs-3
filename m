From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:49:22 +0000
Message-ID: <68383.c529745891@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529745891
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what's the general opinion of adding the basic NixOS paths etc. by default to systemd services.

I'd say it's something we need to do because we already expect that environment.

And it seems maybe https://github.com/NixOS/nixpkgs/pull/67942 already implemented the option we need for this.
