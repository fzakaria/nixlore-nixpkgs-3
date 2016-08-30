From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowPrio removed from rustBeta and rustUnstable
Date: Tue, 30 Aug 2016 08:34:14 +0000
Message-ID: <18101.c243370795@nixpkgs.nixlore.dev>
In-Reply-To: <18101@nixpkgs.nixlore.dev>
References: <18101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18101#issuecomment-243370795
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Nixpkgs generally should not include beta/prerelease versions of packages anyway. But if they are included, they should be marked `lowPrio`.
