From: "AbigailBuccaneer" <AbigailBuccaneer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quvi: can't find binary module 'socket.core' from luasockets
Date: Tue, 08 Nov 2016 22:03:35 +0000
Message-ID: <20268.c259273870@nixpkgs.nixlore.dev>
In-Reply-To: <20268@nixpkgs.nixlore.dev>
References: <20268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20268#issuecomment-259273870
X-GitHub-Login: AbigailBuccaneer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @mornfall (the maintainer for both `quvi` and `luasocket`).

Also, probably a separate bug for the Lua package, but I'm not sure if the package search path should include the `/usr/lib/...` entries.
