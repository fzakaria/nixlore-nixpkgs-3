From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: update from 0.9.1a to 0.9.2
Date: Sat, 28 Feb 2015 13:43:37 +0000
Message-ID: <6050.c76526577@nixpkgs.nixlore.dev>
In-Reply-To: <6050@nixpkgs.nixlore.dev>
References: <6050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6050#issuecomment-76526577
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this update is not as trivial as updating the hash. `pkgconfig` is a new dependency and there seems to be a problem with absolute paths in the script `make_rel_symlink.py`. I hope I have time to look into this after my exams.
