From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some simple package checks
Date: Fri, 27 May 2016 13:49:53 +0000
Message-ID: <15004.c222151200@nixpkgs.nixlore.dev>
In-Reply-To: <15004@nixpkgs.nixlore.dev>
References: <15004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15004#issuecomment-222151200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular case: `Libs.private` are supposed to be only relevant during static linking, IIRC. We typically don't do that. In general it would certainly be nice, but unfortunately there are many similar wish-list items that seem like noone has time to pick up...
