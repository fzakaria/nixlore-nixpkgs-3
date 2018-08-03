From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Fri, 03 Aug 2018 12:01:23 +0000
Message-ID: <17494.c410232711@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-410232711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a rather special use case, but I disabled this on the `t4{a,b}` machines on Hydra.  That certainly lead to some slight slow-down, but reliability increased.  The machines don't have that little RAM (2-3 GiB/thread) and `"big-parallel"` builds didn't go to them, but some problems still happened daily.
