From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Sat, 01 Sep 2018 10:28:19 +0000
Message-ID: <45492.c417849080@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-417849080
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Incidentally, I've found that Steam Play doesn't work at all unless I override with steam.override { nativeOnly = true; }.

@tadfisher what nixos version are you on? I just found out native is marked broken both in master and 18.03. Still, I confirm it works for me and indeed I could play a game with steam play that was not working without the override

@abbradar is it still segfaulting for you?
