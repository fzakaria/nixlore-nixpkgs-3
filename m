From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03: pythonPackages.bcrypt missing dependency six
Date: Sun, 06 Aug 2017 21:27:13 +0000
Message-ID: <27992.c320533903@nixpkgs.nixlore.dev>
In-Reply-To: <27992@nixpkgs.nixlore.dev>
References: <27992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27992#issuecomment-320533903
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, I seem to have misread some things. Turns out this is actually an issue in bcrypt's packaging which is fixed by 669f5819e20a4d21b6054b64e079ac2a555d4b1c. Can we backport that?
