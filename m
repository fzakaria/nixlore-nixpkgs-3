From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator unusable
Date: Mon, 18 Jul 2016 14:06:24 +0000
Message-ID: <17057.c233338377@nixpkgs.nixlore.dev>
In-Reply-To: <17057@nixpkgs.nixlore.dev>
References: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057#issuecomment-233338377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared with release-16.03, running qtcreator on master gives these warnings:

```
$ ./result/bin/qtcreator 
QGtkStyle could not resolve GTK. Make sure you have installed the proper libraries.
QGtkStyle could not resolve GTK. Make sure you have installed the proper libraries.
QGtkStyle could not resolve GTK. Make sure you have installed the proper libraries.
...
```

I think this may be due to the multiple outputs change.
