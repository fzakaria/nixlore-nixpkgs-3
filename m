From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 16:37:18 +0000
Message-ID: <40149.c388417410@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388417410
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it's stuck on:
```
../../3rdparty/chromium/printing/backend/cups_helper.h:8:10: fatal error: 'cups/cups.h' file not found
#include <cups/cups.h>
```
