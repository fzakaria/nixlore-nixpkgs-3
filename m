From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: qt4 -> qt5; 1.8.0 -> 1.8.1
Date: Fri, 13 Oct 2017 04:39:50 +0000
Message-ID: <30342.c336348591@nixpkgs.nixlore.dev>
In-Reply-To: <30342@nixpkgs.nixlore.dev>
References: <30342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30342#issuecomment-336348591
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I don't have to wait for another multi-hour build!

I will strongly recommend working against ```nixos-unstable``` instead of master so that all your dependencies are pre-built. That dramatically cuts down on the build time.
