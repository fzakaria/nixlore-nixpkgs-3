From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Tue, 09 Jun 2020 10:19:59 +0000
Message-ID: <55201.c641192783@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-641192783
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively, after removing my custom `TMPDIR` I’m not hit by this issue anymore, since my use case has evolved. Let’s say it’s a very specific issue that don’t affect many people, so we can close it and focus on more important things :)
