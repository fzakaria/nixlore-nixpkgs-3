From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: remote devices lost on reboot
Date: Sun, 23 Jun 2019 18:18:03 +0000
Message-ID: <63662.c504774985@nixpkgs.nixlore.dev>
In-Reply-To: <63662@nixpkgs.nixlore.dev>
References: <63662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63662#issuecomment-504774985
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this was a bug, which was introduced by the declarative changes.
It should be fixed by 0a2b9719fd82fdd4dc3267da80a941777e4e4a4a though
