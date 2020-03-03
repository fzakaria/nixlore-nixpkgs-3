From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 3.0.0 -> 3.4.5
Date: Tue, 03 Mar 2020 16:59:24 +0000
Message-ID: <81622.c594056483@nixpkgs.nixlore.dev>
In-Reply-To: <81622@nixpkgs.nixlore.dev>
References: <81622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81622#issuecomment-594056483
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nix-review pr 81622`` gives me:
```
builder for '/nix/store/xjvyyhmck6yqd2yykg8y3y9z0vbdwh29-gotop-3.4.5-go-modules.drv' failed with exit code 1; last 10 log lines:
  agent> executing /nix/bin/nix-store
  unpacking sources
  unpacking source archive /nix/store/mb9hyabwizqmr2dflw2by5nbwpr18q2r-source
  source root is source
  patching sources
  configuring
  building
  go: github.com/StackExchange/wmi@v0.0.0-20180116203802-5d049714c4a6: Get "https://proxy.golang.org/github.com/%21stack%21exchange/wmi/@v/v0.0.0-20180116203802-5d049714c4a6.mod": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:48100->[::1]:53: read: connection refused
  builder for '/nix/store/xjvyyhmck6yqd2yykg8y3y9z0vbdwh29-gotop-3.4.5-go-modules.drv' failed with exit code 1
  12868: failed: NixTransientFailure builder for '/nix/store/xjvyyhmck6yqd2yykg8y3y9z0vbdwh29-gotop-3.4.5-go-modules.drv' failed with exit code 1
cannot build derivation '/nix/store/xs8j5w1hpy5qhr4jqyyqi3x7vrpqazvk-gotop-3.4.5.drv': 1 dependencies couldn't be built
```
