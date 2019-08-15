From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Thu, 15 Aug 2019 13:48:58 +0000
Message-ID: <66501.c521647502@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521647502
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~
➜ nix-prefetch-url https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg
[29.5 MiB DL]
path is '/nix/store/137457rdz78dbmws3y1ff46jf2j9bdb3-Python-Language-Server-linux-x64.0.3.43.nupkg'
04kgajsajsm33n9qnhhi472bgm7v9kqwpzgjjyx60kd9rb72np11
```

I don't think it can be replaced without compiling the source seeing how there are dlls in the archive. Also have no clue if that is the correct project since the version naming seems to be off or maybe they just got lazy?
