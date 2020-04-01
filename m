From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Wed, 01 Apr 2020 06:37:48 +0000
Message-ID: <83245.c607064013@nixpkgs.nixlore.dev>
In-Reply-To: <83245@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#issuecomment-607064013
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I did not test it other than by building it.

Ohh, I should have mentioned it before I merged. I did test it on a Pantheon system, but I actually couldn't reproduce the issue before and after when running a program in a shell with unset XDG_DATA_DIRS. I guess I'll leave that up to @lovesegfault to find out. (I tested it with vlc)
