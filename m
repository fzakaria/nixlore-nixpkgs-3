From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plexamp: init
Date: Tue, 21 Jul 2020 14:35:12 +0000
Message-ID: <85408.c661899435@nixpkgs.nixlore.dev>
In-Reply-To: <85408@nixpkgs.nixlore.dev>
References: <85408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85408#issuecomment-661899435
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@killercup I _just_ checked with rofi, and the icon appears to be missing. I also seem to be having intermittent issues building the package as `appimageTools.defaultFhsEnvArgs.multiPkgs pkgs` pulls in [`gst_all_1.gtreamer`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L85) which is broken.

This seems fixed in #93398 but that isn't merged in yet 😞
