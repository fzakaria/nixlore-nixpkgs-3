From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: fix SSL certificate error
Date: Fri, 20 May 2016 13:15:54 +0000
Message-ID: <15579.c220602465@nixpkgs.nixlore.dev>
In-Reply-To: <15579@nixpkgs.nixlore.dev>
References: <15579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15579#issuecomment-220602465
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think there's no need to with this patch (the test uses `nixos-install` which now always uses `cacert` from Nix store).
