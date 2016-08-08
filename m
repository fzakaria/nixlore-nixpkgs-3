From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Mon, 08 Aug 2016 10:14:19 +0000
Message-ID: <17494.c238195977@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238195977
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: Shouldn't this option be named `boot.tmpfsOnTmp` (as it mounts a `tmpfs` on /tmp, not /tmp on a tmpfs).
