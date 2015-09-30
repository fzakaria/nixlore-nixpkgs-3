From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Wed, 30 Sep 2015 23:54:23 +0000
Message-ID: <10082.c144577073@nixpkgs.nixlore.dev>
In-Reply-To: <10082@nixpkgs.nixlore.dev>
References: <10082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10082#issuecomment-144577073
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, my opinion follows:

##### Pros
- Integrates better with existing dwarf fortress package.
- DFHack binary includes stonesense. (#10082 doesn't)

##### Cons
- Does not build DFHack from source. (#10082 does)

Is it too much to ask to build DFHack from source in this PR? I think doing this will make an even cleaner solution.
