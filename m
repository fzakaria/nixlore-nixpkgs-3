From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Wed, 15 Apr 2020 10:56:07 +0000
Message-ID: <64560.c613968827@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-613968827
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, it seems that all my coc extensions work fine now (and probably could have from the start as well) due to this commit https://github.com/rvolosatovs/infrastructure/commit/e4b59fb19edb8ae10b8b206d57463b86d9c122ee - the key is ordering, `coc-nvim` must come first, which is quite obvious.
I'm pretty embarassed by how long it took me to figure it out, but then again I did not rely on these anyway.
Just wanted to point it out for future reference in case someone is struggling with this.
