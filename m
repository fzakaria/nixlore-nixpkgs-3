From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Tue, 15 Mar 2016 08:23:42 +0000
Message-ID: <13916.c196713307@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-196713307
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future, there should a bit more advanced xrandrHeads configuration that allows other kinds of monitor layouts (like 2x2). It might be best to remove the automatic `RightOf` option, and allow users to set it themselves. This would mean `multihead*` names cannot be used, as these would not be visible to the user. Instead some name based on the output name should be used like `DP-0` or `HDMI-0`. This will however become a breaking change again. What do you think?
