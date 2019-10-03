From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2 network manager services linked - network manager does not start
Date: Thu, 03 Oct 2019 17:28:32 +0000
Message-ID: <69547.c538044633@nixpkgs.nixlore.dev>
In-Reply-To: <69547@nixpkgs.nixlore.dev>
References: <69547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69547#issuecomment-538044633
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the workflow we had to follow for NetworkManager
* https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md

That's because it causes a rebuild of so many packages. For release branches we follow a similar format, just without `-next` branches.
