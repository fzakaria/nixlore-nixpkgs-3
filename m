From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.23.2 -> 1.24.2
Date: Mon, 26 Sep 2016 18:10:50 +0000
Message-ID: <18943.c249650230@nixpkgs.nixlore.dev>
In-Reply-To: <18943@nixpkgs.nixlore.dev>
References: <18943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18943#issuecomment-249650230
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Well, the stdenv bootstrap tarball build uses `pkgs.busybox`, so we do need this patch.
