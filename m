From: "maddovr" <maddovr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 22 May 2020 22:22:11 +0000
Message-ID: <84117.c632930955@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-632930955
X-GitHub-Login: maddovr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The multicore version is still only EA only to iron out bugs, moreover, their vulkan backend is in a problematic state (massive memory leaks). This emulator is advancing very rapidly, honestly you'd realistically want to update it every week or so (Each month, we basically get new games being playable from start to finish on the emu).

EDIT: Moreover, it came to my attention, that thanks to yuzu multiple issues in mesa have been discovered and patches were made, some of them without even having a proper MR as of yet.
