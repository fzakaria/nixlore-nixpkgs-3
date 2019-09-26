From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Reduce closure size of Qt applications
Date: Thu, 26 Sep 2019 17:25:27 +0000
Message-ID: <69426.c535605365@nixpkgs.nixlore.dev>
In-Reply-To: <69426@nixpkgs.nixlore.dev>
References: <69426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69426#issuecomment-535605365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's quite a few like this:
```
builder for '/nix/store/dn35q0hd08zrjvzkz25zmb958ia332lb-libkscreen-5.16.5.drv' failed with exit code 1; last 10 log lines:
    with requested version "5.12.0".

    The following configuration files were considered but not accepted:

      /nix/store/vwsj5vlvkf00laiqfy0yg5wxkx2xdm40-qtbase-5.11.3-dev/lib/cmake/Qt5/Qt5Config.cmake, version: 5.11.3



  -- Configuring incomplete, errors occurred!
  See also "/build/libkscreen-5.16.5/build/CMakeFiles/CMakeOutput.log".
```
