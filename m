From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: use purple-2 as purple_plugin_path
Date: Tue, 30 Oct 2018 12:29:40 +0000
Message-ID: <49440.c434281371@nixpkgs.nixlore.dev>
In-Reply-To: <49440@nixpkgs.nixlore.dev>
References: <49440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49440#issuecomment-434281371
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to keep both paths to prevent breakage, especially if we want to backport this.
