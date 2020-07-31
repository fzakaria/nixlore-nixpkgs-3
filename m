From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Fri, 31 Jul 2020 13:39:05 +0000
Message-ID: <79258.c667124494@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-667124494
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which method of network configuration do you use? I use NetworkManager, that might be why it works for me.

I do use NetworkManager too,

checkout https://github.com/fnlaai/nixconf/blob/master/networking.nix

is it because I combine it with dnscrypt?

https://github.com/fnlaai/nixconf/blob/master/services.nix
