From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: Add option to install dfhack.
Date: Thu, 17 Sep 2015 23:31:10 +0000
Message-ID: <9897.c141276574@nixpkgs.nixlore.dev>
In-Reply-To: <9897@nixpkgs.nixlore.dev>
References: <9897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9897#issuecomment-141276574
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DFHack is a separate derivation so as not to be too invasive to the original dwarf fortress derivation. If you prefer, I can make changes to the phases inside dwarf fortress itself to support dfhack.
