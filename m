From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile-gnome: fix build by building gwrap with guile-2.0
Date: Wed, 27 Sep 2017 10:52:46 +0000
Message-ID: <29836.c332484184@nixpkgs.nixlore.dev>
In-Reply-To: <29836@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836#issuecomment-332484184
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait do not merge, I just discovered that you can set the guile version directly in pkgs/top-level/all-packages.nix, so I'll update this PR to do that instead some time.
