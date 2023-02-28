From: "2457205703" <2457205703@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Tue, 28 Feb 2023 10:49:34 +0000
Message-ID: <66755.c1447963212@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-1447963212
X-GitHub-Login: 2457205703
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had the same problem with Mathematica 12 which I was able to work around by:
> 
> ```shell
> export USE_WOLFRAM_LD_LIBRARY_PATH=1
> export QT_XCB_GL_INTEGRATION=none
> ```
> 
> The first statement is of course specific to Mathematica but I believe the second one should fix other Qt applications as well.

why export QT_XCB_GL_INTEGRATION=none 

can fix the problem in pyqt5.qtwebengine when qtwebengine initialize :

librga:RGA_GET_VERSION:3.02,3.020000 
ctx=0x34782fd0,ctx->rgaFd=3 
Rga built version:7bf9abf 
Could not initialize GLX
Aborted
