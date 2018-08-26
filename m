From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Sun, 26 Aug 2018 15:18:33 +0000
Message-ID: <45045.c416046153@nixpkgs.nixlore.dev>
In-Reply-To: <45045@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#issuecomment-416046153
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> following http://conntrack-tools.netfilter.org/manual.html#helpers but it is failing since nfct does not like it:

> $ sudo nfct add helper ssdp inet udp
>nfct v1.4.5: netlink error: Invalid argument

Hmm that doesn't fail in ubuntu bionic with nfct v1.4.4
