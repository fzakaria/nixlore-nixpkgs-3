From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphite2: 1.2.4 -> 1.3.6 for multiple CVEs
Date: Mon, 14 Mar 2016 16:56:54 +0000
Message-ID: <13918.c196410530@nixpkgs.nixlore.dev>
In-Reply-To: <13918@nixpkgs.nixlore.dev>
References: <13918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13918#issuecomment-196410530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the version bump seems nontrivial, but the only item from changelog that might cause us some problems is "removing full bidi support". I suppose we can risk that on the release branches, unless someone feels like finding or preparing security-only patches against 1.2.4.
