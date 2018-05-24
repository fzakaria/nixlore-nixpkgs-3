From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.4.0 -> 0.4.1
Date: Thu, 24 May 2018 16:08:15 +0000
Message-ID: <41030.c391771078@nixpkgs.nixlore.dev>
In-Reply-To: <41030@nixpkgs.nixlore.dev>
References: <41030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41030#issuecomment-391771078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41030&attempt_id=2cbcd911-8eaa-4bb8-9751-f9cf5ddeb7f7)

Attempted: nheko

Partial log (click to expand)
```
  Add the installation prefix of "Qt5MacExtras" to CMAKE_PREFIX_PATH or set
  "Qt5MacExtras_DIR" to a directory containing one of the above files.  If
  "Qt5MacExtras" provides a separate development package or SDK, be sure it
  has been installed.


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-nheko-0.4.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/ghixsn2x4i9n2fxzci9szbii4a49qd7d-nheko-0.4.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/ghixsn2x4i9n2fxzci9szbii4a49qd7d-nheko-0.4.1.drv' failed
```
