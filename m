From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `PYTHONPATH=/nix/store/...python-nose/.../site-packages python` import nose fails
Date: Thu, 06 Dec 2012 18:13:01 +0000
Message-ID: <209.c11096887@nixpkgs.nixlore.dev>
In-Reply-To: <209@nixpkgs.nixlore.dev>
References: <209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209#issuecomment-11096887
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify that that literal command behaves as reported, and that if I modify the PYTHONPATH to include the egg directly it works.
