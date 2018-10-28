From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix sha256 for 3.2.3
Date: Sun, 28 Oct 2018 08:26:57 +0000
Message-ID: <49322.c433686062@nixpkgs.nixlore.dev>
In-Reply-To: <49322@nixpkgs.nixlore.dev>
References: <49322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49322#issuecomment-433686062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49322&attempt_id=1862d9d4-1ec8-4b4b-8c16-726e3fd27369)

Attempted: electrum

Partial log (click to expand)
```
     if (index < 0 || index >= m_items.size())
                      ~~~~~~^~~~~~~~~~~~~~~~~
/build/source/Source/WebKit2/UIProcess/qt/WebPopupMenuProxyQt.cpp: In member function 'void WebKit::PopupMenuItemModel::buildItems(const WTF::Vector<WebKit::WebPopupItem>&)':
/build/source/Source/WebKit2/UIProcess/qt/WebPopupMenuProxyQt.cpp:253:23: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
     for (int i = 0; i < webPopupItems.size(); i++) {
                     ~~^~~~~~~~~~~~~~~~~~~~~~
building of '/nix/store/kdy6qprh2c2jdmallx9gw8yi94dwpqyf-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/j440b3xr5nqghrkv008cl9i0cnnfhb4y-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6bzf1r3xarslfvac8jik5fx1wpvw6jiv-electrum-3.2.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6bzf1r3xarslfvac8jik5fx1wpvw6jiv-electrum-3.2.3.drv' failed
```
