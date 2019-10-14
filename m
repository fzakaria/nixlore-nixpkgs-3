From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kazam package broken on unstable
Date: Mon, 14 Oct 2019 21:57:50 +0000
Message-ID: <71031.c541946000@nixpkgs.nixlore.dev>
In-Reply-To: <71031@nixpkgs.nixlore.dev>
References: <71031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71031#issuecomment-541946000
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I ran into was 
* https://github.com/hzbd/kazam/issues/20#issuecomment-449975842

Fix was https://github.com/hzbd/kazam/pull/21/, but it appears this tool is abandoned
* https://aur.archlinux.org/packages/kazam#comment-675562

And I don't particularly have patience for abandonware in nixpkgs, especially maintaining them.
