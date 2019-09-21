From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifyd: 0.2.11 -> 0.2.14
Date: Sat, 21 Sep 2019 22:04:13 +0000
Message-ID: <69193.c533833424@nixpkgs.nixlore.dev>
In-Reply-To: <69193@nixpkgs.nixlore.dev>
References: <69193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69193#issuecomment-533833424
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the command line options `cache_path` and `config` have been renamed to `cache-path` and `config-path`, respectively. Thus line 31 of the service file `nixos/modules/services/audio/spotifyd.nix` needs to be updated. Could you fix this?
