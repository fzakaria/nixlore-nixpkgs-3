From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update `etc` example to not use a real config file
Date: Wed, 27 Apr 2016 15:57:20 +0000
Message-ID: <15028.c215129819@nixpkgs.nixlore.dev>
In-Reply-To: <15028@nixpkgs.nixlore.dev>
References: <15028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15028#issuecomment-215129819
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the file in this commit (`nixos/modules/system/etc/etc.nix`) what's being used here in the manual?
https://nixos.org/releases/nixos/unstable/nixos-16.09pre79453.32b7b00/manual/options.html#opt-environment.etc

**EDIT:** nevermind, I guess so! (even though I don't know how it's being used like that)
https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=%22%2Fnix%2Fstore%2F...%2Fetc%2Fdir%2Ffile.conf.example%22&type=Code
