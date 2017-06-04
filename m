From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sun, 04 Jun 2017 07:33:09 +0000
Message-ID: <26337.c306023873@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-306023873
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not `iKVM.jar`, but you need to extend the `PATH` of IPMIView in the `wrapper` to include `$out/jre/bin/`
