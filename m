From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 14:48:50 +0000
Message-ID: <31129.c341445440@nixpkgs.nixlore.dev>
In-Reply-To: <31129@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#issuecomment-341445440
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing we could definitely do is merge skypeforlinux 8 into master under a new attribute `skypeforlinux8` if either its `name` is not `skypeforlinux-${version}`, or it is adjusted with `lowPrio`.
