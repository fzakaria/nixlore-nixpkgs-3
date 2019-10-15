From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli is broken on 19.09
Date: Tue, 15 Oct 2019 08:37:07 +0000
Message-ID: <71096.c542103622@nixpkgs.nixlore.dev>
In-Reply-To: <71096@nixpkgs.nixlore.dev>
References: <71096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71096#issuecomment-542103622
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.npmjs.com/package/azure-cli warns pretty loudly that one should migrate to Azure CLI 2.0 from https://github.com/Azure/azure-cli, and there's also https://github.com/NixOS/nixpkgs/issues/39638 asking for removal.

As the old node based `azure-cli` is entirely broken by now, I opened #71170 to remove it.

Work on adding version 2 is happening in https://github.com/NixOS/nixpkgs/issues/40073.
