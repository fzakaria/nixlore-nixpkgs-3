From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Mon, 16 May 2016 13:59:14 +0000
Message-ID: <15498.c219431698@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-219431698
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also here are the links from the system path for `libQt5XcbQpa`:

``` sh-session
$ readlink /run/current-system/sw/lib/libQt5XcbQpa.so.5*
/nix/store/bx34kkw8yjkh70515hy0wximjvx2dh00-qtbase-5.5.1/lib/libQt5XcbQpa.so.5
/nix/store/bx34kkw8yjkh70515hy0wximjvx2dh00-qtbase-5.5.1/lib/libQt5XcbQpa.so.5.5
/nix/store/bx34kkw8yjkh70515hy0wximjvx2dh00-qtbase-5.5.1/lib/libQt5XcbQpa.so.5.5.1
/nix/store/kfj94grdfkyn1ryd8kj7vdx470sbp1kb-qtbase-5.6.0/lib/libQt5XcbQpa.so.5.6
/nix/store/kfj94grdfkyn1ryd8kj7vdx470sbp1kb-qtbase-5.6.0/lib/libQt5XcbQpa.so.5.6.0
```
