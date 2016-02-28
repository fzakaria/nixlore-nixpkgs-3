From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 28 Feb 2016 23:03:42 +0000
Message-ID: <7701.c189964208@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-189964208
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat When I merged yesterday, there were non-trivial conflicts in stdenv, glibc, perl, curl, and systemd. (That's just off the top of my head, there may be others.) The release branch was just made; are those mass rebuilds still going into the release, or has the window for that closed?
