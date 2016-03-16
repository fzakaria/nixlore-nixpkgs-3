From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Wed, 16 Mar 2016 13:31:14 +0000
Message-ID: <13916.c197330500@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-197330500
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really want to put all xrandr options into the Nix system, or just have `above`, `right`, `left`, and `below`?

By the way, there doesn't seem to be a way to making `monitorConfig` optional. Even with `mkOption` and `default` setting.
