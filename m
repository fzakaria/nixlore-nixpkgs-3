From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre does not build
Date: Mon, 25 Apr 2016 17:38:14 +0000
Message-ID: <14938.c214453334@nixpkgs.nixlore.dev>
In-Reply-To: <14938@nixpkgs.nixlore.dev>
References: <14938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14938#issuecomment-214453334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no explicit `qmake` call in the expression, and if I add `qmakeHook`, it fails earlier:

```
configuring
Usage: qmake [mode] [options] [files]
[...]
```
