From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where did mysqldump go?
Date: Tue, 02 Jul 2019 11:34:56 +0000
Message-ID: <64132.c507637927@nixpkgs.nixlore.dev>
In-Reply-To: <64132@nixpkgs.nixlore.dev>
References: <64132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64132#issuecomment-507637927
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable is moved to mariadb.client package.
One can install the package with "nix-env -iA nixos.mariadb.client" command.
I have opened a discussion to decide whether to keep MariaDB split into client and server packages, or revert to the previous state.
https://github.com/NixOS/nixpkgs/issues/63723
