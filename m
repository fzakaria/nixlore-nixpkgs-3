From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Mon, 26 Feb 2024 19:55:24 +0000
Message-ID: <66406.c1965141880@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-1965141880
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I found one hibernation/resume success on encrypted swap partition in 2022

https://discourse.nixos.org/t/unable-hibernate-with-encrypted-swap/23418/4

Otherwise there seems to be [another way](https://www.worldofbs.com/nixos-framework/) through a swap file, on a partition system encrypted with LUKS. And [another success](https://notes.tiredofit.ca/books/linux/page/installing-nixos-encrypted-btrfs-impermanance/revisions/76/changes) here too.
