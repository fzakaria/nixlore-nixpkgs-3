From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] io: fix gcc5 build
Date: Sat, 26 Mar 2016 16:11:43 +0000
Message-ID: <14221.c201874787@nixpkgs.nixlore.dev>
In-Reply-To: <14221@nixpkgs.nixlore.dev>
References: <14221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14221#issuecomment-201874787
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for ‘/nix/store/7d87nbh6ac3lpc80mama6v5i0k5fr891-io-2013.12.04.drv’ failed with exit code 2
error: build of ‘/nix/store/7d87nbh6ac3lpc80mama6v5i0k5fr891-io-2013.12.04.drv’ failed
The invocation of "nix-build -A io /home/travis/.nox/nixpkgs" failed
=== The build failed due to running out of memory:
[  444.589545] Out of memory: Kill process 8813 (io_static) score 932 or sacrifice child
[  444.597522] Killed process 8813 (io_static) total-vm:15172616kB, anon-rss:7116312kB, file-rss:864kB
=== Please disregard the result of this Travis build.
```

At least the build progressed beyond the point of the hydra failure ...
