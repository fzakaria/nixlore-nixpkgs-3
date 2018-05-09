From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.3.4 -> 2.4.1
Date: Wed, 09 May 2018 19:39:41 +0000
Message-ID: <39566.c387852129@nixpkgs.nixlore.dev>
In-Reply-To: <39566@nixpkgs.nixlore.dev>
References: <39566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39566#issuecomment-387852129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39566&attempt_id=97e72507-acd3-456b-aa15-ebdec4915b04)

Attempted: owncloud-client

Partial log (click to expand)
```
  "Qt5MacExtras" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  CMakeLists.txt:218 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-owncloud-client-2.4.1.drv-0/owncloudclient-2.4.1/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/iyriz96wpkhahvsj9pipkslwg5zwp0v0-owncloud-client-2.4.1.drv' failed with exit code 1
error: build of '/nix/store/iyriz96wpkhahvsj9pipkslwg5zwp0v0-owncloud-client-2.4.1.drv' failed
```
