From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 4.0 -> 4.2, qt4 -> qt5
Date: Mon, 09 May 2016 09:20:12 +0000
Message-ID: <15233.c217816015@nixpkgs.nixlore.dev>
In-Reply-To: <15233@nixpkgs.nixlore.dev>
References: <15233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15233#issuecomment-217816015
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @joelmo, the error in Travis is now: 

```
checking for qmake... /usr/bin/qmake
configure: error: qmake-qt5 not found in current PATH. Maybe QT development environment isn't available. (qt5-devel)
```

Perhaps it works locally if you don't have chroot-builds enabled for nix?
