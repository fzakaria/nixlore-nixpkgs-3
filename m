From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Thu, 23 Feb 2017 15:10:35 +0000
Message-ID: <13944.c282018312@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-282018312
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Networkd activates `network-online.target` correctly. With 66f553974b74378c524f08b3c7d745907927e6c4 on master it also works with dhcpcd.

As `network-online.target` now works as expected for all use cases we can close this.
