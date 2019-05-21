From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdm: init at 2.07
Date: Tue, 21 May 2019 20:17:23 +0000
Message-ID: <61764.c494542097@nixpkgs.nixlore.dev>
In-Reply-To: <61764@nixpkgs.nixlore.dev>
References: <61764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61764#issuecomment-494542097
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus 

The Dark Mod was originally released as a total conversion modification for Doom 3, but with the release of version 2.0 it became completely standalone on the id Tech 4 game engine. The game's source code is licensed under the GNU General Public License 3 and all other non-software components are under Creative Commons BY-NC-SA.[3]

https://en.wikipedia.org/wiki/The_Dark_Mod
https://svn.thedarkmod.com/publicsvn/darkmod_src/trunk/LICENSE.txt

The package only contains code. Game assets get downloaded by the user with `tdm_update`.
