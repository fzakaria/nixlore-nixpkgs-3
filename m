From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multibootusb can not find the Qt platform plugin "xcb"
Date: Wed, 06 Mar 2019 09:50:27 +0000
Message-ID: <56921.c470041800@nixpkgs.nixlore.dev>
In-Reply-To: <56921@nixpkgs.nixlore.dev>
References: <56921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56921#issuecomment-470041800
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel @samueldr, that's another invocation where currently [QT_PLUGIN_PATH needs to be prefixed](https://github.com/peterhoeg/nixpkgs/commit/89cfbb9cb27317ef688e0d4e3d5681faaa53f87b) to make it runnable from nix-shell.

possible fixes: https://github.com/NixOS/nixpkgs/pull/44047, https://github.com/NixOS/nixpkgs/pull/54525
