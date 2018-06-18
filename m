From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.2 -> 20.3.8
Date: Mon, 18 Jun 2018 21:05:01 +0000
Message-ID: <42170.c398195418@nixpkgs.nixlore.dev>
In-Reply-To: <42170@nixpkgs.nixlore.dev>
References: <42170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42170#issuecomment-398195418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42170&attempt_id=33aa3641-53c4-4643-ab3b-0fe61d3bd9f4)

Attempted: erlangR20

Partial log (click to expand)
```
 ERLC   ../ebin/wxLocale.beam
 ERLC   ../ebin/wxGraphicsPen.beam
 ERLC   ../ebin/wxHtmlLinkEvent.beam
 ERLC   ../ebin/wxGraphicsPath.beam
 ERLC   ../ebin/wxFileDataObject.beam
 ERLC   ../ebin/wxScreenDC.beam
 ERLC   ../ebin/wxMDIClientWindow.beam
 ERLC   ../ebin/wxDateEvent.beam
building of '/nix/store/5kkr658vsqvlyprz8q1g34rqp8ad3zhf-erlang-20.3.8.drv' timed out after 3600 seconds
error: build of '/nix/store/5kkr658vsqvlyprz8q1g34rqp8ad3zhf-erlang-20.3.8.drv' failed
```
