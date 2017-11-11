From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.18.2 -> 2.18.3 (fixes multiple CVE's)
Date: Sat, 11 Nov 2017 02:20:39 +0000
Message-ID: <31502.c343633425@nixpkgs.nixlore.dev>
In-Reply-To: <31502@nixpkgs.nixlore.dev>
References: <31502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31502#issuecomment-343633425
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ensure that when you merge this, it is backported to 17.09 (with the other webkitgtk bumps too. Backport with `git cherry-pick -x`)
