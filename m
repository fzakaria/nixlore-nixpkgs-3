From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Get rid of systemConfig kernel parameter
Date: Sun, 17 Nov 2019 10:29:59 +0000
Message-ID: <60256.r318012251@nixpkgs.nixlore.dev>
In-Reply-To: <60256@nixpkgs.nixlore.dev>
References: <60256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60256#pullrequestreview-318012251
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The idea to remove systemConfig LGTM.

There are few more occurrences of "systemConfig" across the repo:

a. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/init-script/init-script-builder.sh#L52
b. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L3
c. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/activation-script.nix#L72
d. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L68
e. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/docker-container.nix#L52

Should systemConfig be removed in those too?
