From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 18:49:52 +0000
Message-ID: <50517.c439639029@nixpkgs.nixlore.dev>
In-Reply-To: <50517@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#issuecomment-439639029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50517&attempt_id=92ed6ced-57c0-476a-8abb-164eec9d48ff)

Attempted: planner

Partial log (click to expand)
```
shrinking /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/lib/planner/plugins/libxmlplanner-plugin.so
shrinking /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/lib/planner/storage-modules/libstorage-mrproject-1.so
shrinking /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/lib/planner/file-modules/libmrp-xsl.so
shrinking /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/lib/planner/file-modules/libmrp-xml.so
gzipping man pages under /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/lib  /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/bin
patching script interpreter paths in /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325
checking for references to /build in /nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325...
cannot link '/nix/store/.links/083jmrnv0i3fnqdar551i71hwypiwz4x6jgrnqhgzbwmdjhwp1yz' to '/nix/store/vlhy07li8xbx06gbxk8890j6r3v36lnc-planner-20180325/share/locale/nb/LC_MESSAGES/planner.mo': No space left on device
```
