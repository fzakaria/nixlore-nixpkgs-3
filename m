From: "sadan4" <sadan4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Tue, 15 Sep 2026 21:19:48 +0000
Message-ID: <57780.c5688244357@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-5688244357
X-GitHub-Login: sadan4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this, shocked it hasn't been fixed yet
`fc-cache -rv` worked for me
