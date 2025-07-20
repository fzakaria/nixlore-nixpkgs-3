From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sun, 20 Jul 2025 20:53:15 +0000
Message-ID: <368449.c3094789199@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-3094789199
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250720205315.oa0MiYukHxOxhXTfYQTb7BxcIX1ivtlajfoEGi5Ln1I@z>

Based on what is said in the manpage, systemd-tmpfiles by default seems to only look at `/` when deciding whether to create a subvolume or directory.

See https://github.com/NixOS/nixpkgs/pull/78046#discussion_r925814040 and [this discussion](https://discourse.nixos.org/t/snapper-should-snapshots-subvolumes-be-created-automatically/22329/9).
