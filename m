From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Tue, 26 Jun 2018 08:12:34 +0000
Message-ID: <42548.c400220429@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-400220429
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into the code and the following line is responsible for selecting `libinput` or `evdev`:
https://github.com/KDE/plasma-desktop/blob/6a4b5870fb2ff918df9e5b8f708e8039b394177e/kcms/mouse/backends/x11/x11_backend.cpp#L56

Could you post your configuration.nix? I must be missing something and thus the libinput backend is not selected.
