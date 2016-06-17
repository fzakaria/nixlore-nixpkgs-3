From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Fri, 17 Jun 2016 11:17:20 +0000
Message-ID: <15926.c226744244@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-226744244
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, maybe I just have wrong configuration, but after adding `qt5.qtbase.gtk` to `systemPackages` and without `gtkStyle` flag.

```
$ qjackctl
qjackctl: symbol lookup error: /nix/store/7fx9g64j8n72wnvnc97f80ga6i7zk5zn-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
```
