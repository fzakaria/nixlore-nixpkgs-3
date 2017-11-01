From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 20:44:05 +0000
Message-ID: <31097.c341236420@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341236420
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Maybe try `-offscreen` option to `asy`. Also, it looks like your video card model and the driver you use are relevant.
