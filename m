From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python improvement: import all modules after the build is finished
Date: Tue, 30 May 2017 08:56:59 +0000
Message-ID: <3821.c304816621@nixpkgs.nixlore.dev>
In-Reply-To: <3821@nixpkgs.nixlore.dev>
References: <3821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3821#issuecomment-304816621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't think its worth using here, there's a nice effort at https://github.com/LuisAlejandro/pypicontents/tree/contents that monkeypatches setup.py to determine which arguments were passed to `setup(...)` and out of that determine which modules are available.

(we might use that method to extract dependencies without building wheels!)
