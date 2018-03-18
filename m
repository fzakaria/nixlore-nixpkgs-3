From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: 0.7.0 -> 0.8.0
Date: Sun, 18 Mar 2018 18:08:06 +0000
Message-ID: <37333.c374025329@nixpkgs.nixlore.dev>
In-Reply-To: <37333@nixpkgs.nixlore.dev>
References: <37333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37333#issuecomment-374025329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37333&attempt_id=f30d6069-926b-4712-83ab-6fc3acfeabbc)

Attempted: qtkeychain

Partial log (click to expand)
```
helpviewer_qwv.cpp: In member function 'virtual void HelpPage::triggerAction(QWebPage::WebAction, bool)':
helpviewer_qwv.cpp:205:33: warning: this statement may fall through [-Wimplicit-fallthrough=]
             closeNewTabIfNeeded = true;
             ~~~~~~~~~~~~~~~~~~~~^~~~~~
helpviewer_qwv.cpp:206:9: note: here
         default:        // fall through
         ^~~~~~~
building of '/nix/store/wqr0rl0k4bf3vllwbka26bqzc7yq7aaj-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/z12dvm6ymxy7vw6yv78gdwcx6cbisfvp-qtkeychain-qt4-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z12dvm6ymxy7vw6yv78gdwcx6cbisfvp-qtkeychain-qt4-0.8.0.drv' failed
```
