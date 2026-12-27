From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librespeed: make gixy happy
Date: Sun, 27 Dec 2026 18:41:52 +0000
Message-ID: <608161.c8127684527@nixpkgs.nixlore.dev>
In-Reply-To: <608161@nixpkgs.nixlore.dev>
References: <608161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608161#issuecomment-8127684527
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, I'm just noticing this is disabled by default: <https://github.com/NixOS/nixpkgs/blob/6e3d764031e937b58f127689ab1a43f335fea439/nixos/modules/services/web-servers/nginx/default.nix#L1456-L1457>

Let me figure out why I ran into this...
