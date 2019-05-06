From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Mon, 06 May 2019 07:55:18 +0000
Message-ID: <53043.c489536753@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-489536753
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Should this module configure the firewall to allow incoming UDP packets on the specified port?

Not sure, for wg-quick we have outgoing packets first. So incoming packets would fall into a RELATED state and i presume (without checking) that related packets are already allowed.
