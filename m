From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/munin: port to python
Date: Fri, 06 Dec 2019 00:06:23 +0000
Message-ID: <74935.c562373803@nixpkgs.nixlore.dev>
In-Reply-To: <74935@nixpkgs.nixlore.dev>
References: <74935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74935#issuecomment-562373803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed! It seems the systemd timer unit is firing a bit slowly, I did override it in the test (and dropped some hydra workaround which shouldn't apply anymore).

@x123 PTAL.
