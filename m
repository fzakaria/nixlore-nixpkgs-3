From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 21 Apr 2018 21:28:00 +0000
Message-ID: <26508.c383332790@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383332790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=0102b9dc-925b-4425-aaf8-028b0e6498a0)

Attempted: altcoins.peercoin, altcoins.peercoind

Partial log (click to expand)
```
../../JavaScriptCore/runtime/JSTypeInfo.h:73:52: note: use '&' for a bitwise operation
        unsigned isFinal() const { return m_flags2 && (IsJSFinalObject >> 8); }
                                                   ^~
                                                   &
../../JavaScriptCore/runtime/JSTypeInfo.h:73:52: note: remove constant to silence this warning
        unsigned isFinal() const { return m_flags2 && (IsJSFinalObject >> 8); }
                                                  ~^~~~~~~~~~~~~~~~~~~~~~~~~
building of '/nix/store/v087ch2gdfi2i7gzw6g3gmswxygxhb1j-qt-4.8.7.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/xnrhs1c2wwdh7k0g3b6a0c8slx4s6nmj-peercoin-0.5.4ppc.drv': 2 dependencies couldn't be built
error: build of '/nix/store/fzk1h1x2in6w07xrsypvpk3wqzk2ggyj-peercoind-0.5.4ppc.drv', '/nix/store/xnrhs1c2wwdh7k0g3b6a0c8slx4s6nmj-peercoin-0.5.4ppc.drv' failed
```
