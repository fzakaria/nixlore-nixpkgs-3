From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Fri, 08 May 2020 12:45:32 +0000
Message-ID: <86957.c625798052@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-625798052
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you apply the patch, please also send it upstream.

Unfortunately, it doesn't work (application crashes on startup).

The question is, do we really need to patch it at all? Upstream will fix this in a few weeks and then we can drop go1.13 for good, if we hate it that much :). But there's no point in having a broken package in nixpkgs. 

Regarding module development (which I want to partake) - of course I coul work on the module definition in my own repo where 1.13 still exists, but that's not the main issue.
