From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Sat, 28 Mar 2020 21:04:16 +0000
Message-ID: <83406.c605519334@nixpkgs.nixlore.dev>
In-Reply-To: <83406@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#issuecomment-605519334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made the changes. Thanks.
> 
> Should `cap_net_raw` be added only when `dhcpNoBind` is used?

It is not needed otherwise. So it sounds like a good idea.
