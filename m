From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 02:48:19 +0000
Message-ID: <68383.c529745699@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529745699
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we'll have with gnome 3.34's systemd units

Hmm, perhaps, haven't taken a crack at those yet.

To me it makes sense that services should have access to the default path and xdg vars, but it does make things less pure I guess :laughing:
