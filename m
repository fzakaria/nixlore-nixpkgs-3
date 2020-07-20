From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: init at 2.0.0
Date: Mon, 20 Jul 2020 17:54:45 +0000
Message-ID: <76960.c661241868@nixpkgs.nixlore.dev>
In-Reply-To: <76960@nixpkgs.nixlore.dev>
References: <76960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76960#issuecomment-661241868
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This is normal for qt applications on non-nixos because of qt's attempts at locating plugins - it needs a slight workaround~ I was going to say this but realized that I'm behind the times and someone's fixed this situation with `wrapQtAppsHook`, so I added that and it works out of the box now.
