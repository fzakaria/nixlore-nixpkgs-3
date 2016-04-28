From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Thu, 28 Apr 2016 16:57:53 +0000
Message-ID: <15046.c215494235@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-215494235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have a patch changing the private deps somehow, in `pkgs/development/tools/misc/pkgconfig/requires-private.patch`. I don't remember exact details. IIRC there wasn't broad consensus about the meaning of requires-private, so different packages expected different things from it...
