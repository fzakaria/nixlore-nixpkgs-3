From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove ruby_2_1 constraint on hruby
Date: Mon, 04 Apr 2016 17:19:11 +0000
Message-ID: <13920.c205402392@nixpkgs.nixlore.dev>
In-Reply-To: <13920@nixpkgs.nixlore.dev>
References: <13920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13920#issuecomment-205402392
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I have tried `https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=hruby` before asking but could not find anything useful. At some point there was a line `hruby = addExtraLibrary (dontCheck super.hruby) pkgs.ruby_2_1;` in https://github.com/peti/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix but it is now completely removed by      the commit that fixes this issue.
