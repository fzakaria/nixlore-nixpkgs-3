From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 19:23:10 +0000
Message-ID: <36296.c370255925@nixpkgs.nixlore.dev>
In-Reply-To: <36296@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#issuecomment-370255925
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 now `enableService` doesn't need to be used (see its description), it will be enabled with `mkDefault` if `gnome-keyring` is enabled, but `gnome3` is not enabled.
Furthermore I added the test to `release.nix` to actually evaluate it :)
