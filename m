From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXstudio crashes on open file dialog
Date: Sat, 04 Mar 2023 15:57:22 +0000
Message-ID: <79034.c1454785474@nixpkgs.nixlore.dev>
In-Reply-To: <79034@nixpkgs.nixlore.dev>
References: <79034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79034#issuecomment-1454785474
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works `env -i HOME="$HOME" DISPLAY="$DISPLAY" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" ./result/bin/texstudio`
