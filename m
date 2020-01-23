From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use 64-bit libva
Date: Thu, 23 Jan 2020 21:35:53 +0000
Message-ID: <78388.c577887982@nixpkgs.nixlore.dev>
In-Reply-To: <78388@nixpkgs.nixlore.dev>
References: <78388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78388#issuecomment-577887982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually getting errors :( 
```
/home/jon/.local/share/Steam/steamapps/common/Underlords/game/underlords.sh: line 104: 13345 Segmentation fault      (core dumped) ${STEAM_RUNTIME_PREFIX} ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
```
