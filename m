From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bittorrent nixos test times out nondeterministically
Date: Mon, 01 Apr 2019 15:01:30 +0000
Message-ID: <58672.c478615785@nixpkgs.nixlore.dev>
In-Reply-To: <58672@nixpkgs.nixlore.dev>
References: <58672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58672#issuecomment-478615785
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen it with OfBorg running tests recently (can't remember exactly which packages and the logs have been overwritten). But I am picking some random examples from Hydra which show a similar pattern:
https://hydra.nixos.org/build/91516533
https://hydra.nixos.org/build/91490315/log/tail
https://hydra.nixos.org/build/91489420/log/tail

Similar timeout but maybe related (?):
https://hydra.nixos.org/build/91516731/
https://hydra.nixos.org/build/91490815/log/tail

Another probably unrelated type of VM error, which appeared more frequently:
https://hydra.nixos.org/build/91516907/log/tail
https://hydra.nixos.org/build/91491489/log/tail
