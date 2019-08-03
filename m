From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnjBootstrap: 110.84 -> 110.91
Date: Sat, 03 Aug 2019 04:27:38 +0000
Message-ID: <57916.c517893288@nixpkgs.nixlore.dev>
In-Reply-To: <57916@nixpkgs.nixlore.dev>
References: <57916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57916#issuecomment-517893288
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to assume the build failure is due to sandboxing preventing access to `/usr/bin/xar`.
