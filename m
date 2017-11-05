From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sun, 05 Nov 2017 01:30:15 +0000
Message-ID: <30459.c341942402@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-341942402
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's returning `EAI_NONAME`. Can you verify the contents of `/etc/resolv.conf` at that point during boot?
