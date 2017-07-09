From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Sun, 09 Jul 2017 12:36:47 +0000
Message-ID: <27093.c313917441@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313917441
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 no answer in #dn42...
And nftables doesn't work correctly in archlinux too...
Only after next steps:
1. nftables enabled, ping any ipv6 resource (ipv6 from google, for example) doesn't work.
2. Disable nftables and enable ip6tables. Now you can ping any resource.
3. Disable ip6tables and enable nftables. It's work again... I don't know why.

Maybe nftables can't create some entries, but can read it after ip6tables?
