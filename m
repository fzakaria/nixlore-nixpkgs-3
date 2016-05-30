From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Mon, 30 May 2016 18:59:14 +0000
Message-ID: <15046.c222541378@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-222541378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's true that first we would need `pcre` that creates static libraries. I think that's typically done with different compiler flags, so it would better be done in a separate build anyway.
