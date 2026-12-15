From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmcli-hotspot: init at 0.1.4
Date: Tue, 15 Dec 2026 22:13:36 +0000
Message-ID: <602957.c7751580767@nixpkgs.nixlore.dev>
In-Reply-To: <602957@nixpkgs.nixlore.dev>
References: <602957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602957#issuecomment-7751580767
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Supersedes https://github.com/NixOS/nixpkgs/pull/602723 with a clean commit history"

Please rebase onto `NixOS:master` (to drop the merge commit), squash the changes down to two commits — `maintainers: add varchargvg` followed by `nmcli-hotspot: init at 0.1.4` — and force-push to your working branch rather than opening another PR.
