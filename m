From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: improve kbuildsycoca activation script
Date: Sat, 18 Aug 2018 14:47:46 +0000
Message-ID: <45290.c414062969@nixpkgs.nixlore.dev>
In-Reply-To: <45290@nixpkgs.nixlore.dev>
References: <45290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45290#issuecomment-414062969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, why don't we just use a systemd service for this? Would make it a lot cleaner and avoid activationScripts, and the problems you mentioned along with it
