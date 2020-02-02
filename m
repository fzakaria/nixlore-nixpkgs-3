From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 02 Feb 2020 23:42:22 +0000
Message-ID: <79068.c581190974@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581190974
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the problem:

the officially distributed data.zip is the same as the Make and Play Edition data.zip, they have the same hash. the only difference between these two versions of the game is the flags used to build the game. if -DMAKEANDPLAY is set then the game runs in the Make and Play mode.

if the binary version is distributed with the make and play flag disabled, you can use the zip from the make and play version to play the game. therefore, if you have the full game, you must supply the zip yourself and the binary is built locally as it is not allowed to be redistributed. if you do not have the full game, you get the make and play binary which can be redistributed with the make and play zip (again, this is the same as the standard zip)
