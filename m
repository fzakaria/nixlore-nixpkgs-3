From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Mon, 19 Mar 2018 14:56:07 +0000
Message-ID: <37288.c374241286@nixpkgs.nixlore.dev>
In-Reply-To: <37288@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#issuecomment-374241286
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, this seems like over-engineering. If you really need a different compression method, you can easily keep that in a local git tree.
