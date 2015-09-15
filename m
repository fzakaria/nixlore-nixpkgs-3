From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Tue, 15 Sep 2015 06:11:29 +0000
Message-ID: <9821.c140290760@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-140290760
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the VPN connection between home and work that is at fault. The timing just threw me off (it died immediately after nixos-rebuild over the SSH session).

I'm positive I've had some issues with nixos-rebuild over SSH in the past, but since I cannot reproduce this I'll close this now.
