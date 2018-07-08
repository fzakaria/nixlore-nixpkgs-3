From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dwarf Fortress refactors
Date: Sun, 08 Jul 2018 18:32:24 +0000
Message-ID: <43085.c403306757@nixpkgs.nixlore.dev>
In-Reply-To: <43085@nixpkgs.nixlore.dev>
References: <43085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43085#issuecomment-403306757
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah will update for 0.44.12

I think putting more info in the .json format is probably not good. This is just meant to select the right source format for you. The dfhackVersion & unfuckVersion logic should be done in the dfhack & unfuck expressions. That is what the 'compatible' thing is supposed to be doing already.
