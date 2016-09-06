From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Setting_`nixos.config.networking.enable`:_attribute_?= =?utf-8?q?=E2=80=98networking=E2=80=99_missing?=
Date: Tue, 06 Sep 2016 16:08:36 +0000
Message-ID: <18271.c245001921@nixpkgs.nixlore.dev>
In-Reply-To: <18271@nixpkgs.nixlore.dev>
References: <18271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18271#issuecomment-245001921
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _seems_ that when `(import <nixos> {})` the attribute `nixos.config` is _empty_ (but there is supposed to be `nixos.config.networking`
