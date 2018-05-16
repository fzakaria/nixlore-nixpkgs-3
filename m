From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils: Since Version 2.30 strip is broken
Date: Wed, 16 May 2018 17:31:08 +0000
Message-ID: <40397.c389601853@nixpkgs.nixlore.dev>
In-Reply-To: <40397@nixpkgs.nixlore.dev>
References: <40397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40397#issuecomment-389601853
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Archlinux uses binutils 2.30 too but dmd is still working.
As can be seen at https://git.archlinux.org/svntogit/packages.git/tree/trunk?h=packages/binutils, they incorporated three patches into the build, maybe one of them fixes the issue.
