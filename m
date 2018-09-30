From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43.0 -> 0.44.0
Date: Sun, 30 Sep 2018 14:08:44 +0000
Message-ID: <46153.c425723413@nixpkgs.nixlore.dev>
In-Reply-To: <46153@nixpkgs.nixlore.dev>
References: <46153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46153#issuecomment-425723413
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenMW has also had support for qt5 for the longest time - let's take this opportunity to move to that instead of qt4.

You can use these for reference: https://github.com/NixOS/nixpkgs/pull/33239/commits/3cf88121c33d83f91b465d691512ee648c586e46 and https://github.com/NixOS/nixpkgs/pull/33239/commits/99d7528dc322849a12bd0321f49001b89edd9602
