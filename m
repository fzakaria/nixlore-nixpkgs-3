From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.15.4 -> 2.16.1
Date: Wed, 18 Mar 2020 21:52:03 +0000
Message-ID: <82876.c600877157@nixpkgs.nixlore.dev>
In-Reply-To: <82876@nixpkgs.nixlore.dev>
References: <82876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82876#issuecomment-600877157
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this runtime error. I'm pretty busy now; I suggest not to merge yet.

```
$ gede 
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/run/user/1003/runtime-jd'
14.010| INFO  | Using: /dev/pts/2
14.017| INFO  | Found ctags ('ctags')
QObject::connect: Cannot queue arguments of type 'QTextCursor'
(Make sure 'QTextCursor' is registered using qRegisterMetaType().)
QBackingStore::endPaint() called with active painter; did you forget to destroy it or call QPainter::end() on it?
Segmentation fault (core dumped)
```
