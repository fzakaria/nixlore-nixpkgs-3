From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.15.0.1 -> 0.15.1
Date: Tue, 14 Nov 2017 12:11:50 +0000
Message-ID: <31625.r76419765@nixpkgs.nixlore.dev>
In-Reply-To: <31625@nixpkgs.nixlore.dev>
References: <31625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31625#pullrequestreview-76419765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
checking whether the Boost::Program_Options library is available... yes
checking for exit in -lboost_program_options... yes
checking whether the Boost::Thread library is available... yes
checking for exit in -lboost_thread... yes
checking whether the Boost::Chrono library is available... yes
checking for exit in -lboost_chrono... yes
configure: error: hexdump is required for tests
builder for '/nix/store/ff6l013vym6z40jvzdj3bnx5z6xwgihr-bitcoind-0.15.1.drv' failed with exit code 1
error: build of '/nix/store/ff6l013vym6z40jvzdj3bnx5z6xwgihr-bitcoind-0.15.1.drv' failed on ‘mac1’
error: build of ‘/nix/store/ff6l013vym6z40jvzdj3bnx5z6xwgihr-bitcoind-0.15.1.drv’ failed
```
