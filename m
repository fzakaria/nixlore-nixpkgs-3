From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Sat, 23 Jan 2016 18:10:47 +0000
Message-ID: <12339.c174209441@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-174209441
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that can be cleaned up is that there are currently two md5 files. One of them is a trimmed one that dwarf-therapist uses. But later, when I added dfhack, I added the second, full one since dfhack needs it. I just hadn't got around to refactoring dwarf-therapist to use the full one instead, since it can just trim it.
