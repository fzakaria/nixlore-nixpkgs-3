From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.130 -> 80.0.3987.87
Date: Sun, 09 Feb 2020 22:29:44 +0000
Message-ID: <79242.c583901625@nixpkgs.nixlore.dev>
In-Reply-To: <79242@nixpkgs.nixlore.dev>
References: <79242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79242#issuecomment-583901625
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential (minor) regression (but shouldn't be Nixpkgs specific): On my main laptop I had to disable the [EFF Privacy Badger Extension](https://www.eff.org/privacybadger) (Version 2020.1.13) which prevented all (of the few ones I've tried) pages from loading. But I didn't see any bug reports regarding this yet: https://github.com/EFForg/privacybadger/issues. My other extensions still work without any issues.

Feel free to comment here / open issues if this affects you too (or if someone can confirm this, might be just me).

**Edit:** Forgot to mention this here, but I tried to reproduce this in my test VM, but it worked fine there (with the EFF Privacy Badger extension). Therefore this issue probably only affects me (e.g. due to some specific local state or it only happens in combination with other plugins).
