From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated Mesa to 9.0.2
Date: Sat, 26 Jan 2013 23:19:35 +0000
Message-ID: <277.c12744340@nixpkgs.nixlore.dev>
In-Reply-To: <277@nixpkgs.nixlore.dev>
References: <277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277#issuecomment-12744340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More precisely, from a very recent discussion with @edolstra I deduce that the priority now is to stabilize quickly the current stdenv-updates and merge it into the master.

Then there's the stdenv-updates-gcc47 branch to start testing by hydra. Some say they're using it for some time, so I think the mesa-9 stuff could also go into testing at that time, perhaps even within the same branch.
