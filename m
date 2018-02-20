From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perl-Gtk2GladeXML: init at 1.007
Date: Tue, 20 Feb 2018 10:30:48 +0000
Message-ID: <35182.c366934755@nixpkgs.nixlore.dev>
In-Reply-To: <35182@nixpkgs.nixlore.dev>
References: <35182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35182#issuecomment-366934755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35182&attempt_id=1ec6ea0a-6480-4944-8712-ffabd5deb451)

Partial log (click to expand)
```
t/tied-objects.t                 (Wstat: 6 Tests: 0 Failed: 0)
  Non-zero wait status: 6
  Parse errors: No plan found in TAP output
Files=228, Tests=1063, 24 wallclock secs ( 0.51 usr  0.33 sys + 14.59 cusr  4.66 csys = 20.09 CPU)
Result: FAIL
Failed 162/228 test programs. 0/1063 subtests failed.
make: *** [Makefile:2944: test_dynamic] Error 255
builder for '/nix/store/2z3x23r11shznp3syyfxvr44hg8i33c4-perl-Gtk2-1.2498.drv' failed with exit code 2
cannot build derivation '/nix/store/ki3axrf9ly5188qp2zgg5v7l6pj5wdcq-perl-Gtk2-GladeXML-1.007.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ki3axrf9ly5188qp2zgg5v7l6pj5wdcq-perl-Gtk2-GladeXML-1.007.drv' failed
```
