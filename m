From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Compile glibc without -fstack-protector.
Date: Sun, 24 Jun 2012 17:03:12 +0000
Message-ID: <1.c6534532@nixpkgs.nixlore.dev>
In-Reply-To: <1@nixpkgs.nixlore.dev>
References: <1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1#issuecomment-6534532
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the original reason for disabling SSP was because of these build failures:
http://hydra.nixos.org/build/2253903/nixlog/1
http://hydra.nixos.org/build/2258446/nixlog/1
