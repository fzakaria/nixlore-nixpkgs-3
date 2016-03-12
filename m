From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox can't start due to missing libGL.so.1
Date: Sat, 12 Mar 2016 18:07:20 +0000
Message-ID: <13859.c195781961@nixpkgs.nixlore.dev>
In-Reply-To: <13859@nixpkgs.nixlore.dev>
References: <13859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13859#issuecomment-195781961
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, linking up our PyQt .so files against the python interpreter embedded with dropbox doesn't really seem to work (and it would be a pretty crazy thing to ship anyway). 
I think applying https://github.com/bendlas/nixpkgs/commit/a6a85b82b43fa0972b7b02ff07176bfb455a0f6c should fix it. @ttuegel ?
