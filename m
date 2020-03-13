From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.vtk: Fix build
Date: Fri, 13 Mar 2020 13:36:54 +0000
Message-ID: <82336.c598723580@nixpkgs.nixlore.dev>
In-Reply-To: <82336@nixpkgs.nixlore.dev>
References: <82336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82336#issuecomment-598723580
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on Ubuntu with Python 3.7 and 3.8 (and nixpkgs-review succeeds).  VTK seems to be broken separately on Darwin.

Needs backport to 20.03.
