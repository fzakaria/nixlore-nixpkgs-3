From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Protonvpn ng update 2.2.0 to 2.2.2
Date: Wed, 25 Mar 2020 00:28:23 +0000
Message-ID: <81735.c603573903@nixpkgs.nixlore.dev>
In-Reply-To: <81735@nixpkgs.nixlore.dev>
References: <81735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81735#issuecomment-603573903
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that we were missing one dependency with this package: `iptables` . 

On a new installation, I wasn't able to connect to one of the VPNs, until I installed `iptables`. Making the changes @bhipple!
