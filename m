From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 16 Jan 2020 04:26:18 +0000
Message-ID: <77734.c574976142@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-574976142
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar  thanks for responding. I have to confess :

1) I don't know much about systemd in general. 

2) I don't know how to package existing services in nixos (I will find out)

That said, this code allows multiple oned instances for the same user. So at least one of the two services is different. 

Also,  sorry I don't know what you mean by "adding it to our package". Don't modules live in diff hierarchy? (First time module writer ) 

I may not be able to spend effort to package other things, sorry. I believe a service is critical hence adding.
