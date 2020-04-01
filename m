From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: Stop using haskellPackages to build
Date: Wed, 01 Apr 2020 01:39:38 +0000
Message-ID: <82964.c606975651@nixpkgs.nixlore.dev>
In-Reply-To: <82964@nixpkgs.nixlore.dev>
References: <82964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82964#issuecomment-606975651
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball Looks good to me.  A lot of the other PureScript stuff is just installing from binaries, so it makes sense to do the same thing for `psc-package`.

I'll merge this in, but I'd appreciate if you send a follow-up PR adding yourself as a maintainer if `psc-package` is something you depend on.
