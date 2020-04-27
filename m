From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: Backport security fix (CVE-2017-1000070)
Date: Mon, 27 Apr 2020 08:45:59 +0000
Message-ID: <86108.c619828692@nixpkgs.nixlore.dev>
In-Reply-To: <86108@nixpkgs.nixlore.dev>
References: <86108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86108#issuecomment-619828692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use `https://github.com/oauth2-proxy/oauth2-proxy/commit/a316f8a06f3c0ca2b5fc5fa18a91781b313607b2.patch` with `fetchpatch`? You can use
pass `excludes = [ "CHANGELOG.md" ];` to avoid potential diff conflicts.
