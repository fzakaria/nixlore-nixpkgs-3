From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Sun, 01 Jul 2018 20:48:22 +0000
Message-ID: <42554.c401632133@nixpkgs.nixlore.dev>
In-Reply-To: <42554@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#issuecomment-401632133
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be mostly working now, people can checkout numinit/nixpkgs:df if they want a working 0.44.11+therapist+dfhack+unfuck.

Still some weird things going on with therapist not finding memory layout files. Had to manually symlink the therapist share directory into my home folder. Will look into that more.

Would also like a nicer fix for dfhack breaking on Linux, but patching CMakeLists.txt seems to work for now.

So, with all that considered, would like to make some more changes before squashing and requesting a review, but this is a starting point for any of itching to try 0.44.11 on NixOS.
