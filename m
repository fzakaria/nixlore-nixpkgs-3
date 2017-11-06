From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 06 Nov 2017 18:08:55 +0000
Message-ID: <30399.c342235126@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-342235126
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22: That's still pushing the problem one level up: you need the correct path to the script that sources the `set_nixpath.sh` script itself

Also, stepping back, why do we even need to set the `NIX_PATH` in the first place?  Isn't the whole point of this change to not depend on the `NIX_PATH` at all?
