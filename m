From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sat, 09 Jun 2018 15:58:18 +0000
Message-ID: <41726.c395979672@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-395979672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41726&attempt_id=9b5e6762-ef3e-4a18-b120-e32d22f038c9)

Attempted: dwm-status

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `dwm-status`.

To learn more, run the command again with --verbose.
builder for '/nix/store/k1gcb31qfcgbnh6phrcyrl0g5mx1rjrs-dwm-status-0.4.0.drv' failed with exit code 101
error: build of '/nix/store/k1gcb31qfcgbnh6phrcyrl0g5mx1rjrs-dwm-status-0.4.0.drv' failed
```
