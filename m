From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Fri, 26 Jan 2018 22:52:21 +0000
Message-ID: <34265.r91992582@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#pullrequestreview-91992582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../src -o../specs/ ../../src/gen/wxRadioBox.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../src -o../specs/ ../../src/gen/wxRadioButton.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../src -o../specs/ ../../src/gen/wxRegion.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../src -o../specs/ ../../src/gen/wxSashEvent.erl
escript /build/source/bootstrap/lib/erl_docgen/priv/bin/specs_gen.escript -I../../include -I../../src -o../specs/ ../../src/gen/wxSashLayoutWindow.erl
building of '/nix/store/r3066978pg0h9rbadmf9af7kxpi9v70p-erlang-19.3.6.4.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/m345vq87z12r36w5dn8zy1r0cg5v3gcc-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/12nkp7wlz066kv8xcqaph1mijq25krmk-elixir-1.5.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/99611m0arba044f2f079m0m9niyi0v3f-rabbitmq-server-3.7.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/99611m0arba044f2f079m0m9niyi0v3f-rabbitmq-server-3.7.2.drv' failed
```
