From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.1 -> 2.4.2
Date: Sat, 21 Jul 2018 22:55:29 +0000
Message-ID: <43922.c406828548@nixpkgs.nixlore.dev>
In-Reply-To: <43922@nixpkgs.nixlore.dev>
References: <43922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43922#issuecomment-406828548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43922&attempt_id=1d1abe7e-1337-4fae-ac8a-c0b3d741581e)

Attempted: owncloud-client

Partial log (click to expand)
```
  Source/cmake/WebKitCommon.cmake:50 (include)
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/8ylk525ba8kzlw40dcz2chaci7pn7mgy-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/vxsibm5brv320cbhq7wlg5rnn4yixc5i-owncloud-client-2.4.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vxsibm5brv320cbhq7wlg5rnn4yixc5i-owncloud-client-2.4.2.drv' failed
```
