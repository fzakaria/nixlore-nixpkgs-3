From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sun, 05 Apr 2020 14:16:09 +0000
Message-ID: <25311.c609423290@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-609423290
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   This seems to have broken GDM:

And if you do a `git revert 7f838b4ddea`?
