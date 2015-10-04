From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detect brcmfmac requirement
Date: Sun, 04 Oct 2015 00:34:10 +0000
Message-ID: <9971.c145302355@nixpkgs.nixlore.dev>
In-Reply-To: <9971@nixpkgs.nixlore.dev>
References: <9971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9971#issuecomment-145302355
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think we need it added to `kernelModules` here, just enabling all the firmware (by including that module) should be enough.
