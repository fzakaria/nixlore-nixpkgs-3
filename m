From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.1.7 -> 20.2.2
Date: Sat, 16 Dec 2017 13:36:19 +0000
Message-ID: <32722.r83974932@nixpkgs.nixlore.dev>
In-Reply-To: <32722@nixpkgs.nixlore.dev>
References: <32722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32722#pullrequestreview-83974932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
 ERLC	../ebin/wxe_util.beam
 ERLC	../ebin/wxSpinEvent.beam
 ERLC	../ebin/wxListItem.beam
 ERLC	../ebin/wxComboBox.beam
 ERLC	../ebin/wxTaskBarIconEvent.beam
 ERLC	../ebin/wxTreeEvent.beam
 ERLC	../ebin/wxScrollWinEvent.beam
 ERLC	../ebin/wxSpinCtrl.beam
building of '/nix/store/qys4yrmfnsxz4d5bryy7v3f4xqlaankj-erlang-20.2.1.drv' timed out after 1800 seconds
error: build of '/nix/store/qys4yrmfnsxz4d5bryy7v3f4xqlaankj-erlang-20.2.1.drv' failed
```
