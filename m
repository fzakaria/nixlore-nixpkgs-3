From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: use send2trash from nixpkgs
Date: Fri, 19 Oct 2018 20:29:04 +0000
Message-ID: <48718.c431489630@nixpkgs.nixlore.dev>
In-Reply-To: <48718@nixpkgs.nixlore.dev>
References: <48718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48718#issuecomment-431489630
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use the opportunity to also update `meta` ? :smile_cat: 
* homepage is now https://apps.ankiweb.net/
* license should be `agpl3Plus` according to [LICENSE](https://github.com/dae/anki/blob/master/LICENSE) and [source(s)](https://github.com/dae/anki/blob/master/anki/__init__.py)
* add `broken = stdenv.hostPlatform.isAarch64;` after platforms since it was never building according to Hydra
