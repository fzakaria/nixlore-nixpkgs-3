From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] electrum: trezor wallet support & optional UIs
Date: Tue, 31 Mar 2015 21:38:02 +0000
Message-ID: <7110.c88257980@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110#issuecomment-88257980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and works for me, I think it would be better to have PyQt4 on by default. The Trezor plugin needs it for it's pin entry dialog so I made it implicit with that.
