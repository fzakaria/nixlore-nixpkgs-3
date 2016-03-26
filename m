From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: fix build
Date: Sat, 26 Mar 2016 17:44:28 +0000
Message-ID: <14225.c201904816@nixpkgs.nixlore.dev>
In-Reply-To: <14225@nixpkgs.nixlore.dev>
References: <14225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14225#issuecomment-201904816
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
output path ‘/nix/store/w7a552hvyai19q35i31xlfijsl14l6i5-spark-1.6.0-bin-cdh4.tgz’ has r:sha256 hash ‘19ycx1r8g82vkvzmn9wxkssmv2damrg72yfmrgzpc6xyh071g91c’ when ‘0waq8xx4bjj1yvfbadv1gdvz8s4kh5zasicv2n5623ld6lj7zgad’ was expected
fetching path ‘/nix/store/w1829y422rlw53ls9dibpmr9mcakj1yr-apache-maven-3.3.9’...
cannot build derivation ‘/nix/store/78pgri0fch8miki6mw15m4ggj5kldi7z-spark-1.6.0.drv’: 1 dependencies couldn't be built
```

Will investigate this later.
