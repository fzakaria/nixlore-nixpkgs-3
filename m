From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput update
Date: Mon, 16 Oct 2017 15:04:57 +0000
Message-ID: <29784.c336915860@nixpkgs.nixlore.dev>
In-Reply-To: <29784@nixpkgs.nixlore.dev>
References: <29784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29784#issuecomment-336915860
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used to test packages I change/update in NixOS via an overlay instead of touching `nixpkgs` directly. I thought that was going to be good enough, and didn't know better.

I'll specify my `nixpkgs`  on `NIX_PATH`, test that it works, and push fixes. I'll also update libinput to 1.8.902.

Sorry to everyone I've pissed off. Also see #30286.
