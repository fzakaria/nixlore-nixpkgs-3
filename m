From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JabRef 5
Date: Wed, 29 Apr 2020 18:20:51 +0000
Message-ID: <86331.c621381201@nixpkgs.nixlore.dev>
In-Reply-To: <86331@nixpkgs.nixlore.dev>
References: <86331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86331#issuecomment-621381201
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are still at the last 3 because JabRef 4 introduced some breaking changes that were not compatible with the state of Nixpkgs at that time, see https://github.com/NixOS/nixpkgs/pull/72423.
Things are looking better with JabRef, but the `.jar` is no longer shipped standalone. So downloading huge blob just to throw away much of it would be needed.
This is discussed upstream at https://github.com/JabRef/jabref/issues/6340 and https://github.com/JabRef/jabref/issues/5771 - so feel free to ask for the bare `.jar` in these threads or find someone to change the nix expression to build Jabref from source.
