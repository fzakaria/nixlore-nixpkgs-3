From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 12:53:39 +0000
Message-ID: <67613.c525731661@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#issuecomment-525731661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm intrigued by where the python code is in this application.
A search on the repo reveals this
* https://github.com/Yubico/yubikey-manager-qt/search?l=Python&q=python

However I don't see those files in the output
```
result
├── bin
│   └── ykman-gui
└── share
    ├── applications
    │   └── ykman-gui.desktop
    └── ykman-gui
        └── icons
            ├── ykman.icns
            ├── ykman.ico
            └── ykman.png

5 directories, 5 files
```

So I think `ykman-cli` uses python, and perhaps python is used during the build?
