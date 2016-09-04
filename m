From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Setting_`nixos.config.networking.enable`:_attribute_?= =?utf-8?q?=E2=80=98networking=E2=80=99_missing?=
Date: Sun, 04 Sep 2016 10:11:01 +0000
Message-ID: <18271.c244594254@nixpkgs.nixlore.dev>
In-Reply-To: <18271@nixpkgs.nixlore.dev>
References: <18271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18271#issuecomment-244594254
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my `configuration.nix` is actually split over ~50 files. The snippet above is one of these files, I return a list from it and concat this list with other lists, setting `environment.systemPackages = lists` in my main file.

I can try what you suggested as soon as I'm back at my other machine where this problem occured.
