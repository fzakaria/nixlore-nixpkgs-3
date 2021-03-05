From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drone-server: init
Date: Fri, 05 Mar 2021 08:40:09 +0000
Message-ID: <73971.c791260319@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971#issuecomment-791260319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure git does not use dnsutils/bind for resolving hostnames. I have the nscd socket bind mounted into the chroot. However this is completly off-topic since this module does not configure any runner.
