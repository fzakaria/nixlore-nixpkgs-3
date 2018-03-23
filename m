From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 3.0beta2 -> 4.0
Date: Fri, 23 Mar 2018 06:48:23 +0000
Message-ID: <37686.c375560766@nixpkgs.nixlore.dev>
In-Reply-To: <37686@nixpkgs.nixlore.dev>
References: <37686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37686#issuecomment-375560766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37686&attempt_id=dea543b0-7d0c-46c3-b045-5edd97075058)

Attempted: swiften

Partial log (click to expand)
```
  CXX Swiften/VCards/VCardManager.o
  CXX Swiften/VCards/VCardStorage.o
  CXX Swiften/Network/ProxiedConnection.o
  CXX Swiften/Network/HTTPConnectProxiedConnection.o
  CXX Swiften/Network/HTTPConnectProxiedConnectionFactory.o
  CXX Swiften/Network/SOCKS5ProxiedConnection.o
  CXX Swiften/Network/SOCKS5ProxiedConnectionFactory.o
  CXX Swiften/Network/BoostConnection.o
building of '/nix/store/dqa78ayy7rcjzixyj74lxnlkgnmj7k65-swiften-4.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/dqa78ayy7rcjzixyj74lxnlkgnmj7k65-swiften-4.0.drv' failed
```
