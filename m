From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Mon, 03 Dec 2018 19:43:55 +0000
Message-ID: <51161.c443843809@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-443843809
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@develCuy the build is still failing.

```
$ nix build -f . palemoon
error: build of '/nix/store/vcs6np2sp57wwf0ipdskvjpmfsaxjiiq-palemoon-28.2.1.drv' on 'ssh://yl@zeus.home.nasreddine.com' failed: builder for '/nix/store/vcs6np2sp57wwf0ipdskvjpmfsaxjiiq-palemoon-28.2.1.drv' failed with exit code 1
builder for '/nix/store/vcs6np2sp57wwf0ipdskvjpmfsaxjiiq-palemoon-28.2.1.drv' failed with exit code 1; last 10 log lines:
  14:58.06 Packaging quitter@mozilla.org.xpi...
  14:58.17 331 compiler warnings present.
  14:58.57 Notification center failed: Install the python dbus module to get a notification when the build finishes.
  14:58.57 We know it took a while, but your build finally finished successfully!
  To view resource usage of the build, run |mach resource-usage|.
  To take your build for a test drive, run: |mach run|
  glibPreInstallPhase
  installing
  cp: cannot stat '/nix/store/lzg5ysvkjb1h9p93pqfx1j06b8wzgsg1-palemoon-src/application/palemoon/branding/official/16.png': No such file or directory
  builder for '/nix/store/vcs6np2sp57wwf0ipdskvjpmfsaxjiiq-palemoon-28.2.1.drv' failed with exit code 1
[0 built (1 failed), 60 copied (288.5 MiB), 68.6 MiB DL]
error: build of '/nix/store/vcs6np2sp57wwf0ipdskvjpmfsaxjiiq-palemoon-28.2.1.drv' failed
```

Can you please attempt to build it yourself and let me know when it's ready and is building correctly? Thanks!
