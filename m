From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg21: Fix scdaemon for usb smartcards
Date: Fri, 17 Feb 2017 14:47:49 +0000
Message-ID: <22891.c280669207@nixpkgs.nixlore.dev>
In-Reply-To: <22891@nixpkgs.nixlore.dev>
References: <22891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22891#issuecomment-280669207
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis This is a guess on my part, but I would expect not. The included patches fix a regression introduced by 2.1.18, and since OSX users have had this problem with previous versions, I would be surprised if this fixed things for them. Still, it seems worthwhile for someone to test this on OSX.
