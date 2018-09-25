From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Tue, 25 Sep 2018 08:34:08 +0000
Message-ID: <47306.rc220103021@nixpkgs.nixlore.dev>
In-Reply-To: <47306.patch.ea6d6d051d26@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.patch.ea6d6d051d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r220103021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
> @@ -0,0 +1,27 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:

tests that are supposed to run on hydra are also added to `nixos/release.nix`.
