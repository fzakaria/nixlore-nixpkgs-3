From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Wed, 17 Jul 2019 03:05:17 +0000
Message-ID: <64720.c512083023@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-512083023
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the NixOS test now "passes", but I'm seeing errors in the output like

```
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-alice'
```

among others that somehow get drawn to the desktop after I run it interactively
![Screenshot from 2019-07-16 23 03 13](https://user-images.githubusercontent.com/28888242/61344070-f5a10800-a81d-11e9-812b-a3ed36c716f3.png)
