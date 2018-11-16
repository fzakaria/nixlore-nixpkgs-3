From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gtk.iconCache: Disable by default
Date: Fri, 16 Nov 2018 21:12:31 +0000
Message-ID: <50453.c439528833@nixpkgs.nixlore.dev>
In-Reply-To: <50453@nixpkgs.nixlore.dev>
References: <50453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50453#issuecomment-439528833
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, um good point.. Maybe it should be conditional on `xserver.enable` after all?
