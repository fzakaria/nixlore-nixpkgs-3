From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Sun, 04 Nov 2018 23:26:05 +0000
Message-ID: <49716.c435718642@nixpkgs.nixlore.dev>
In-Reply-To: <49716@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#issuecomment-435718642
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu 
I'm not seeing the ability to use vscode insiders within nixpkgs prior to this change.
So the commit msg `fix insiders build` is confusing.

Also if I were to override vscode with `isInsiders` it's still fetching the stable `.deb` source.
