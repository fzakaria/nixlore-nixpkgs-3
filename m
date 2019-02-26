From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Tue, 26 Feb 2019 13:52:58 +0000
Message-ID: <56273.c467446010@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-467446010
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lol it finished but:

```
~/tmp/GA $ ls /nix/store/fv2x8b23ma1nvmjcw94jwls0cbzxjfj1-ga-0.8.0/
~/tmp/GA $
```

```
make[1]: Leaving directory '/build/ga/server'
make -C client install
make[1]: Entering directory '/build/ga/client'
mkdir -p ../../bin
cp -f ga-client ../../bin
cp -f *.ttf ../../bin
make[1]: Leaving directory '/build/ga/client'
cp -fr config ../bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fv2x8b23ma1nvmjcw94jwls0cbzxjfj1-ga-0.8.0
```

Is there somewhere the build path? rofl it just compiled the bins and then > /dev/null -ed em :D

So far:
25 files changed, 63 insertions(+), 63 deletions(-)
