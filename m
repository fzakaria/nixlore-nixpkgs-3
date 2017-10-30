From: "bledari" <bledari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to set network broadcast address from config
Date: Mon, 30 Oct 2017 00:59:16 +0000
Message-ID: <26196.c340318136@nixpkgs.nixlore.dev>
In-Reply-To: <26196@nixpkgs.nixlore.dev>
References: <26196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26196#issuecomment-340318136
X-GitHub-Login: bledari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you close this? 

Doing:
networking.localCommands = ''
ifconfig eth0 broadcast 192.some.ip.address
'';

is not the nix way. This should be a feature request I guess
