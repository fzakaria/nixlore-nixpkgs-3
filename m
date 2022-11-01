From: "ezequielsousabr" <ezequielsousabr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Cannot mix incompatible Qt library
Date: Tue, 01 Nov 2022 14:16:26 +0000
Message-ID: <38148.c1298576762@nixpkgs.nixlore.dev>
In-Reply-To: <38148@nixpkgs.nixlore.dev>
References: <38148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38148#issuecomment-1298576762
X-GitHub-Login: ezequielsousabr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem when updating the system recently. I've tested keepassxc and other programs, but it's not just happening with keepassxc. This is related to new version of qt. Other programs do not open and the output is the same.

`Cannot mix incompatible Qt library (5.15.2) with this library (5.15.6)
Abortado (imagem do núcleo gravada)
`
