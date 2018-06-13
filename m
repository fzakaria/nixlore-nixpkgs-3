From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.webkitgtk: 2.20.2 -> 2.20.3
Date: Wed, 13 Jun 2018 22:02:50 +0000
Message-ID: <41937.c397102246@nixpkgs.nixlore.dev>
In-Reply-To: <41937@nixpkgs.nixlore.dev>
References: <41937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41937#issuecomment-397102246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41937&attempt_id=6732580d-3ccf-4438-9c0e-31c6a7e38eb1)

Attempted: webkitgtk

Partial log (click to expand)
```
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:13 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-webkitgtk-2.20.3.drv-0/webkitgtk-2.20.3/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-webkitgtk-2.20.3.drv-0/webkitgtk-2.20.3/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/490j3zv9mzc81mb5znwhyyhcl8216qi5-webkitgtk-2.20.3.drv' failed with exit code 1
error: build of '/nix/store/490j3zv9mzc81mb5znwhyyhcl8216qi5-webkitgtk-2.20.3.drv' failed
```
