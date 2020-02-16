From: "emacsomancer" <emacsomancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2020.1 -> 2020.2
Date: Sun, 16 Feb 2020 16:58:58 +0000
Message-ID: <80159.c586728594@nixpkgs.nixlore.dev>
In-Reply-To: <80159@nixpkgs.nixlore.dev>
References: <80159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80159#issuecomment-586728594
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested execution of all binary files (usually in ./result/bin/)
> 
> Could you please give a bit more details about how you tested it?

There's a daemon that runs in the background (`mullvad-daemon`) and a GUI (`mullvad-gui`)  that connects to the daemon. I'm using both of them in a normal fashion.
