From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Sun, 16 Feb 2020 18:34:31 +0000
Message-ID: <80196.c586737768@nixpkgs.nixlore.dev>
In-Reply-To: <80196@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-586737768
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that gssapi patchset does not apply and we need to wait until the package is updated the debian (where we fetch the gssapi patch from).
