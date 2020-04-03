From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Fri, 03 Apr 2020 21:47:52 +0000
Message-ID: <59901.c608703060@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-608703060
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strike that. I haven't seen it *recently*, and if my quite-hazy memory serves, it went away when I dropped a dependency (causing cura's built-in implementation to be used for the purpose at-hand).

`numpy-stl`, maybe? Unfortunately, https://code.alephobjects.com/ is down right now, so I can't reach the bugtracker entry associated with the bug the change was intended to fix.
