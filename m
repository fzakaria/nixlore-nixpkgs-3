From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AccountsService in NixOS ignores vendor extensions
Date: Fri, 01 Nov 2019 00:19:29 +0000
Message-ID: <72396.c548619057@nixpkgs.nixlore.dev>
In-Reply-To: <72396@nixpkgs.nixlore.dev>
References: <72396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72396#issuecomment-548619057
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think we could drop the `/* Ensure it looks like "../../dbus-1/interfaces/${name}" */`  then.
