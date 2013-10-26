From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix .deepOverride on poppler, glib by moving the default derivation into callPackage call
Date: Sat, 26 Oct 2013 12:17:27 +0000
Message-ID: <1115.c27145088@nixpkgs.nixlore.dev>
In-Reply-To: <1115@nixpkgs.nixlore.dev>
References: <1115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1115#issuecomment-27145088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I see now. So the key is that the package attributes are _unmodified_ results of callPackage, then they are overridable.

But on the whole, it would be good to compose some docs on overriding, e.g. on the wiki. If someone who understands it did it, that would be great (if someone like that even exists :)
