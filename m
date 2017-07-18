From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE plasma broken on master
Date: Tue, 18 Jul 2017 06:39:31 +0000
Message-ID: <27461.c315972180@nixpkgs.nixlore.dev>
In-Reply-To: <27461@nixpkgs.nixlore.dev>
References: <27461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27461#issuecomment-315972180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's likely https://github.com/NixOS/nixpkgs/commit/3cb745d5a69018829ac15f7d5a508135f6bda123. It changed the form of `nix/propagated-user-env-packages`. Should be fixed by https://github.com/NixOS/nixpkgs/pull/27427. It will likely take some days before it ends up in master.
