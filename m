From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Sun, 14 Oct 2018 12:33:57 +0000
Message-ID: <46667.c429622779@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-429622779
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. @markuskowa with your approval this is ready for a merge. We will need to test rebuilding of `python36Packages.hoomd-blue` and `python36Packages.hoomd-blue-mpi`. I have verified that both build on my machine with sandbox. Hoomd tests were turned off but I can vouch that the program does run (with and without mpi) and was able to run several examples without errors.
