From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting timezone via timedatectl
Date: Sun, 09 Jul 2017 08:15:16 +0000
Message-ID: <26469.c313906011@nixpkgs.nixlore.dev>
In-Reply-To: <26469@nixpkgs.nixlore.dev>
References: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469#issuecomment-313906011
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now blocked until https://github.com/NixOS/systemd/pull/11 gets merged and nixpkgs gets systemd v234. It will also at that point no longer cause a mass rebuild, as the change that causes a mass rebuild is the systemd update and not the module changes.
