From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` switches out of graphical mode
Date: Sat, 06 Aug 2016 13:39:30 +0000
Message-ID: <17560.c238023770@nixpkgs.nixlore.dev>
In-Reply-To: <17560@nixpkgs.nixlore.dev>
References: <17560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17560#issuecomment-238023770
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that what's happening is that the X session is being killed (thanks to kmicu for pointing that out).
