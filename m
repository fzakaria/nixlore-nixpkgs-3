From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Fri, 12 Oct 2018 01:02:14 +0000
Message-ID: <47306.rc224646470@nixpkgs.nixlore.dev>
In-Reply-To: <47306.rc220103021@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.rc220103021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r224646470
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
> @@ -0,0 +1,27 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:

I have added the test to nixos/release.nix.
