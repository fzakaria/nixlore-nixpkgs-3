From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Wed, 20 Jul 2016 02:44:15 +0000
Message-ID: <14823.c233823942@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-233823942
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still relevant as the problem still exists. However, the actual fix is being developed in #15339. That fix is taking a while to get merged as it changes stdenv (modifies the strip phase).
To keep the PR list clean, I think we could close this issue in the meantime.
