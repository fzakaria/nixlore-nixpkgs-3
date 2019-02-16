From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Desktop-Bridge 1.1.0 segmentation fault
Date: Sat, 16 Feb 2019 15:39:06 +0000
Message-ID: <54457.c464356598@nixpkgs.nixlore.dev>
In-Reply-To: <54457@nixpkgs.nixlore.dev>
References: <54457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54457#issuecomment-464356598
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the segfault is caused by qt5.12. Calling the package using qt5.11 works for me.

Can you tell me if that solves your issue too ? (I created a [repository](https://github.com/lightdiscord/nixos-nixpkgs-issue-54457) to test the changes).
