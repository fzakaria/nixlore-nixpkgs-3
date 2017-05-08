From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable 1.12pre5344_eba840c8 fails to build
Date: Mon, 08 May 2017 11:31:22 +0000
Message-ID: <25607.c299842820@nixpkgs.nixlore.dev>
In-Reply-To: <25607@nixpkgs.nixlore.dev>
References: <25607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25607#issuecomment-299842820
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because your kernel is too old (< 4.6 I think).

I'm working on a fix for older kernels.
