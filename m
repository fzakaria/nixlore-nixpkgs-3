From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Thu, 28 Apr 2016 13:16:45 +0000
Message-ID: <15046.c215419605@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-215419605
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact is that for other distros it may be useful, but probably for nix it's not because of rpath. Maybe we should patch pkgconfig to ignore private libs for dynamic linking? @vcunat @edolstra
