From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Mon, 08 Jun 2020 18:26:51 +0000
Message-ID: <56988.c640796060@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-640796060
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `wayland-session` looks like it does the correct things (similar to how GDM handles wayland sessions). Looks like it's most likely something that isn't wrapped correctly as noted in https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-539075638.
