From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Thu, 12 Mar 2015 12:06:04 +0000
Message-ID: <6584.c78467817@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-78467817
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's fine it have that code in `master` once a real solution is implemented. For the time being, however, I'd rather not advertise packages that seemingly replace GHC core libraries with other versions when, in fact, we have no idea how to use those packages reliably.
