From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5: Fix src URLs
Date: Sat, 01 Feb 2020 08:50:47 +0000
Message-ID: <78978.c581009231@nixpkgs.nixlore.dev>
In-Reply-To: <78978@nixpkgs.nixlore.dev>
References: <78978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78978#issuecomment-581009231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the rebuilds happen because changing the end-part of URL changes the name of the resulting file as placed into nix store.  Of course, we can specify the name... but before this PR it was wrong and confusing, so I agree with the rebuild (and it's not large anyway).

EDIT: in the end I saw no reason to wait with this simple fix.
