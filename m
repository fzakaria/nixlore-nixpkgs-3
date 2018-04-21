From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sat, 21 Apr 2018 20:53:02 +0000
Message-ID: <39310.c383329038@nixpkgs.nixlore.dev>
In-Reply-To: <39310@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#issuecomment-383329038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39310&attempt_id=baa32a47-154b-42eb-9d1c-c752fc42837c)

Attempted: altcoins.bitcoin-unlimited, altcoins.bitcoin-xt

Partial log (click to expand)
```
In file included from ../JavaScriptCore/wtf/PassRefPtr.h:25:0,
                 from page/WebKitAnimationList.h:29,
                 from page/WebKitAnimationList.cpp:27:
../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of '/nix/store/7zva36frfdcfa9fpydzw2wkbx26yb163-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/vdvipj941dzn2sl3npj0wvhxhjb660zg-bitcoin-unlimited-1.0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mjkhqgn5avp60ryc3rwsr1lpn58is5v9-bitcoin-xt-0.11H.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mjkhqgn5avp60ryc3rwsr1lpn58is5v9-bitcoin-xt-0.11H.drv', '/nix/store/vdvipj941dzn2sl3npj0wvhxhjb660zg-bitcoin-unlimited-1.0.3.0.drv' failed
```
