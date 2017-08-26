From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Sat, 26 Aug 2017 18:25:13 +0000
Message-ID: <25957.c325153846@nixpkgs.nixlore.dev>
In-Reply-To: <25957@nixpkgs.nixlore.dev>
References: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957#issuecomment-325153846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`  environment.systemPackages = with pkgs; [ (steam.override { newStdcpp = true; }) ];`

With the above line it's working fine with mesa drivers.
