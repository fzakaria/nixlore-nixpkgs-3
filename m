From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python: ldappool: 2.2.0 -> 2.3.0"
Date: Mon, 24 Sep 2018 12:22:34 +0000
Message-ID: <47266.c423956131@nixpkgs.nixlore.dev>
In-Reply-To: <47266@nixpkgs.nixlore.dev>
References: <47266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47266#issuecomment-423956131
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't the auto-upgrade script try to build the change like @r-ryantm does? In this case, a simple `nix-build` would've been sufficient.
