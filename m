From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd user services
Date: Tue, 18 Feb 2014 09:38:28 +0000
Message-ID: <1689.c35367070@nixpkgs.nixlore.dev>
In-Reply-To: <1689@nixpkgs.nixlore.dev>
References: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689#issuecomment-35367070
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now working on something similar now (https://github.com/offlinehacker/nix-services). I use supervisor for managing processes(basically expression from @zefhemel for nix-docker), because systemd does not work on darwin.
