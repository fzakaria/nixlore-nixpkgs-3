From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 28 Nov 2019 00:53:28 +0000
Message-ID: <74295.c559299484@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-559299484
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually @Fuuzetsu, after some more research there's a fork of mcomix, mcomix3, that supports gtk3
* https://github.com/multiSnow/mcomix3

I think we should follow fedora and package that to supersede the previous package
* https://src.fedoraproject.org/rpms/mcomix/c/d1de9b3e59de4e236a6c7f751c091eb436a11c8c?branch=master
