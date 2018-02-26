From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium dead on release 17.09?
Date: Mon, 26 Feb 2018 20:05:45 +0000
Message-ID: <35296.c368632342@nixpkgs.nixlore.dev>
In-Reply-To: <35296@nixpkgs.nixlore.dev>
References: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296#issuecomment-368632342
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seems like the build is failing again: https://hydra.nixos.org/build/69979799
While the master build hasn't started yet: https://hydra.nixos.org/build/70051726

I've picked it right now: https://github.com/NixOS/nixpkgs/commit/2ac349a65d0e288314b72846d4adb79ad1c885c6
Can hardly get any worse.
