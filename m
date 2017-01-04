From: "namore" <namore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gorilla-bin: init at 1.5.3.7
Date: Wed, 04 Jan 2017 12:59:10 +0000
Message-ID: <21449.c270364844@nixpkgs.nixlore.dev>
In-Reply-To: <21449@nixpkgs.nixlore.dev>
References: <21449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21449#issuecomment-270364844
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, it is possible. They just bundle dependencies at specific versions as binaries for convenience. Also, the documentation points out that while it is possible to use a system-wide installed version of these dependencies, "the exact details of how to do so are beyond the scope of [the documentation] and are left up to those with sufficient knowledge of the Tcl package system."
Even more warning: "installing all packages globally is untested, and as such your
mileage may vary if you do attempt to do such an install."
In summary, I suppose it's easiest/safest to stick with the gorilla-bin package for now.
