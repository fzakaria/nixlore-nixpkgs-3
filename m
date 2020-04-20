From: "SuperBo" <SuperBo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Mon, 20 Apr 2020 14:29:35 +0000
Message-ID: <85515.c616590995@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-616590995
X-GitHub-Login: SuperBo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main reason is file `*ibus-1.5.22/lib/python3.7/site-packages/gi/overrides/IBus.py` can't be found by pyGObject
