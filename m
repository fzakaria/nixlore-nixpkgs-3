From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 0.40.24 -> 0.42.04
Date: Tue, 12 Jan 2016 18:23:26 +0000
Message-ID: <12338.c171001920@nixpkgs.nixlore.dev>
In-Reply-To: <12338@nixpkgs.nixlore.dev>
References: <12338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12338#issuecomment-171001920
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does dfhack work with this version? It seems like it has an alpha build out at https://github.com/DFHack/dfhack/releases/tag/0.42.04-alpha2, but I haven't tested to see if it builds. Maybe just set `dfHackWorksWithCurrentVersion` to `false` for now?
