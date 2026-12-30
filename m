From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Wed, 30 Dec 2026 10:13:02 +0000
Message-ID: <576743.rc5096778299@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc5091152249@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc5091152249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r5096778299
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230101302.qtkVhuEA3wsC5_GOqw6oVXoijn_nF7etXOCzN6Tljtw@z>

> diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh

I was thinking about it and in the end the better solution is to finally touch `generate_grammers.py`. Have a look.
