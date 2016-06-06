From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: mosh: v1.2.5 fails to build
Date: Mon, 06 Jun 2016 15:50:29 +0000
Message-ID: <10611.c224001202@nixpkgs.nixlore.dev>
In-Reply-To: <10611@nixpkgs.nixlore.dev>
References: <10611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10611#issuecomment-224001202
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this works for me
```
% uname -v   
Darwin Kernel Version 15.6.0: Tue May 17 20:05:28 PDT 2016; root:xnu-3248.60.3~4/RELEASE_X86_64
% which mosh
.../.nix-profile/bin/mosh
% mosh --version
mosh 1.2.5 [build mosh 1.2.5]
Copyright 2012 Keith Winstein <mosh-devel@mit.edu>
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
% 
```
I believe this issue can be closed.
