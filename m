From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.5.0 -> 0.5.1
Date: Sun, 04 Mar 2018 04:19:33 +0000
Message-ID: <36271.c370200910@nixpkgs.nixlore.dev>
In-Reply-To: <36271@nixpkgs.nixlore.dev>
References: <36271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36271#issuecomment-370200910
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you disable `darwin` here and set `meta.platform` to `platforms.linux`? The build tries to use dbus - this does not exist on macOS. There is no indication of macOS support upstream.
