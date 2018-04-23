From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plover 4.0.0.dev6
Date: Mon, 23 Apr 2018 18:39:08 +0000
Message-ID: <37639.c383679058@nixpkgs.nixlore.dev>
In-Reply-To: <37639@nixpkgs.nixlore.dev>
References: <37639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37639#issuecomment-383679058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37639&attempt_id=1cf62925-63bc-4e4b-b505-9c2e44acbf2f)

Attempted: plover

Partial log (click to expand)
```
[16661/17597] CXX obj/content/child/child/storage_util.o
[16662/17597] CXX obj/content/child/child/service_worker_dispatcher.o
[16663/17597] CXX obj/content/child/child/sync_load_response.o
[16664/17597] CXX obj/content/child/child/shared_worker_devtools_agent.o
[16665/17597] CXX obj/content/child/child/shared_memory_received_data_factory.o
building of '/nix/store/6i7iq428d30jqfw9rgx8m1r8nm1n8nkl-qtwebengine-5.10.1.drv' timed out after 4000 seconds
building of '/nix/store/42l2w2vk8x36rwjxrxa5zl91qf0519al-qtwebkit-5.9.1.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/la7gklws9vzb5h1hly4lan51vj8pzpc8-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h4shbq6dmbqbk0sq6yrkq33bdwcclhqq-python3.6-plover-4.0.0.dev6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h4shbq6dmbqbk0sq6yrkq33bdwcclhqq-python3.6-plover-4.0.0.dev6.drv' failed
```
