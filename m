From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.3 -> 1.7.4
Date: Mon, 21 May 2018 09:14:55 +0000
Message-ID: <40830.c390599384@nixpkgs.nixlore.dev>
In-Reply-To: <40830@nixpkgs.nixlore.dev>
References: <40830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40830#issuecomment-390599384
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Since `udiskie` is available at the top level, I would have expected this change to be named `udiskie`, not `python27Packages.udiskie`; and changes to python packages are prefixed with `pythonPackages`, not `python27Packages`.
