From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Thu, 07 Sep 2017 18:46:14 +0000
Message-ID: <29064.c327889481@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-327889481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For maximal flexibility, there could e.g. be a build-time parameter to libredirect &ndash; a list of paths, and it would deactivate itself when in a process outside those subtrees.  But it seems useless to implement such a sledge-hammer until we know at least some *particular* use case.
