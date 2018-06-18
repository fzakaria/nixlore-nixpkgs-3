From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Mon, 18 Jun 2018 21:22:46 +0000
Message-ID: <41935.c398200178@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-398200178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure flags probably aren't exclusive (in standard autotools packaging), but for our flags it seems to make more sense, at least if we go this way of preferring to separate the static and shared builds...
