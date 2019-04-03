From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 1.5.0 -> 1.5.1, tested on nixos x86_64
Date: Wed, 03 Apr 2019 19:21:25 +0000
Message-ID: <58675.c479624294@nixpkgs.nixlore.dev>
In-Reply-To: <58675@nixpkgs.nixlore.dev>
References: <58675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58675#issuecomment-479624294
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure might be related to the fact that our bootstrap SBCL is older both than the Linux bootstrap and than the latest available upstream binary.
