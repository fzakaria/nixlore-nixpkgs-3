From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 15 Dec 2016 21:38:21 +0000
Message-ID: <19926.c267451738@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-267451738
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not simply always bootstrap from the oldest possible version, e.g. 8.1 from 7.10? Such a scheme should always use the shortest number of steps, given a fixed set of binary versions.
