From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: duplicating binary files in client and server packages
Date: Sat, 03 Aug 2019 15:49:42 +0000
Message-ID: <63723.c517934426@nixpkgs.nixlore.dev>
In-Reply-To: <63723@nixpkgs.nixlore.dev>
References: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723#issuecomment-517934426
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, mariadb package includes server and client binaries.
https://github.com/NixOS/nixpkgs/pull/63355
