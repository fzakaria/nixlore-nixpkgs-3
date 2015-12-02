From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 20:37:23 +0000
Message-ID: <11408.c161427068@nixpkgs.nixlore.dev>
In-Reply-To: <11408@nixpkgs.nixlore.dev>
References: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408#issuecomment-161427068
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is `privateNetwork = false`; containers with `privateNetwork = true` start. This is a problem for me though, as I want the container to be accessible over the network.
