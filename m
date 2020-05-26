From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 26 May 2020 17:57:33 +0000
Message-ID: <73795.c634181281@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634181281
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In line with this, if you look at https://repology.org/project/fontconfig/versions all the major distros seem to have moved on to at least 2.13.1 (latest stable, past the breaking changes AFAIK), including

* ubuntu 20.04 LTS (but also since 19.10)
* debian stable 😱
* Arch Linux
* Gentoo
* openSUSE
* Fedora 29 (current is 32)
* CentOS 7 (current is 8)

I think there's a decent case for suggesting that at least 2.13.1 is backported to stable
