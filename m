From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: expose current overlays in pkgs
Date: Sat, 23 Feb 2019 20:23:49 +0000
Message-ID: <56237.c466689695@nixpkgs.nixlore.dev>
In-Reply-To: <56237@nixpkgs.nixlore.dev>
References: <56237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56237#issuecomment-466689695
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably okay, although it makes me a little concerned that packages will start inspecting the overlays - which they definitely should not be doing.
