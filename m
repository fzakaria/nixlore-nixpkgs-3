From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reconsider exporting LD, AS, STRIP etc. in non-cross builds
Date: Wed, 27 Sep 2017 14:08:14 +0000
Message-ID: <29846.c332532971@nixpkgs.nixlore.dev>
In-Reply-To: <29846@nixpkgs.nixlore.dev>
References: <29846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29846#issuecomment-332532971
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't noticed that commit before, but it seems pretty ugly to spam the environment with variables like `SIZE=size` and `CMD=windres` (eh?). Having `LD=ld` definitely seems problematic.
