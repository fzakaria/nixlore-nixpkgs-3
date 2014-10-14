From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replaced retroarchBare with retroarchBareMaster, added a few new cores
Date: Tue, 14 Oct 2014 05:31:03 +0000
Message-ID: <4448.c58992249@nixpkgs.nixlore.dev>
In-Reply-To: <4448@nixpkgs.nixlore.dev>
References: <4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4448#issuecomment-58992249
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might have been an exaggeration to say all emulators.. sorry about that. I specifically tried 3 datapoints, quicknes, nestopia and the already present fceumm. I'll make one more pass over those and some others and collect it here.

@MP2E do you intend to add the bsnes-\* and mame-\* emus to this PR? I also have the, perhaps bad habit, to prefer to edit comments instead of issuing new ones, that is probably why you missed it.

### Test results
- [OK] bsnes-mercury
- [OK] snes9x
- [OK] snes9x-next
- [OK] vba-next
- [OK] vba-m
- [OK] fceumm, loads all roms fine..
- [OK] quicknes, load all roms fine..
- [FAIL] nestopia, failed to load game segfault, all roms..
- [OK] picodrive
- [OK] genesis-plus-gx
- [OK] mupen64-plus
