From: "tinkyholloway" <tinkyholloway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo must be owned by uid 0 and have the setuid bit set
Date: Wed, 01 Aug 2018 02:05:39 +0000
Message-ID: <22914.c409424958@nixpkgs.nixlore.dev>
In-Reply-To: <22914@nixpkgs.nixlore.dev>
References: <22914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22914#issuecomment-409424958
X-GitHub-Login: tinkyholloway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded from 17.03 to 18.03 and I have this problem.

> The idea of the symlink fix is just to make `/var/setuid-wrappers` a symlink to `/run/wrappers/bin`

This did not help.
