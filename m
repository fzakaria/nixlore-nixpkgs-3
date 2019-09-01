From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: fix directory creation errors
Date: Sun, 01 Sep 2019 16:52:37 +0000
Message-ID: <67888.c526935793@nixpkgs.nixlore.dev>
In-Reply-To: <67888@nixpkgs.nixlore.dev>
References: <67888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67888#issuecomment-526935793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat, thanks for figuring this out, will have to watch out for this. I kind of wish systemd-tmpfiles would error out instead of defaulting to `root` though.
