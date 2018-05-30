From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Wed, 30 May 2018 13:11:52 +0000
Message-ID: <41012.c393155994@nixpkgs.nixlore.dev>
In-Reply-To: <41012@nixpkgs.nixlore.dev>
References: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012#issuecomment-393155994
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have enough experience with the other intended use cases for `boot.initrd.network` (e.g. "It can be used to debug failing boot on a remote server" is mentioned in the manual) to comment confidently on whether infinite retries should be the new default. It seems fine to me, but I'd like to see an opinion from someone with more history on this functionality (@abbradar for initial implementation, @edolstra for adding DHCP option).
