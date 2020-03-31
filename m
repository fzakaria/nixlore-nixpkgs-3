From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 31 Mar 2020 16:49:51 +0000
Message-ID: <82920.c606746078@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-606746078
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* move journal-compatible logging config from module to packages because `jitsi-videobridge2` needs different one

I've been able to build the Java apps [from](https://github.com/otevrenamesta/nur-packages/blob/master/pkgs/jitsi-videobridge-git/default.nix) [sources](https://github.com/otevrenamesta/nur-packages/blob/master/pkgs/jicofo-git/default.nix) but haven't tested them very thoroughly yet. Upstream now considers videobridge2 stable, trying to find out what are the major differences.
