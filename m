From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Setting_`nixos.config.networking.enable`:_attribute_?= =?utf-8?q?=E2=80=98networking=E2=80=99_missing?=
Date: Wed, 07 Sep 2016 03:55:34 +0000
Message-ID: <18271.c245168052@nixpkgs.nixlore.dev>
In-Reply-To: <18271@nixpkgs.nixlore.dev>
References: <18271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18271#issuecomment-245168052
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `(import <nixos> {}).config` is empty, then you probably have an evaluation error somewhere, the attribute you're referring to is certainly still available.
