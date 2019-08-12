From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus2: replace alertmanagerURL with new alertmanagers option
Date: Mon, 12 Aug 2019 00:20:41 +0000
Message-ID: <66476.r273487332@nixpkgs.nixlore.dev>
In-Reply-To: <66476@nixpkgs.nixlore.dev>
References: <66476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66476#pullrequestreview-273487332
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As `prometheus2` doesn't seem to support the old option, I guess the removal and change here is perfectly fine.

However I'd wait for another reviewer to merge as my stuff is mostly on NixOS 19.03 where I (admittedly) still use prometheus v1, so I don't have an environment where I can quickly test this :sweat_smile:

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
