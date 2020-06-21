From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 21 Jun 2020 06:59:10 +0000
Message-ID: <88533.c647087777@nixpkgs.nixlore.dev>
In-Reply-To: <88533@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#issuecomment-647087777
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is still open, can you pass `--jCmd=$NIX_BUILD_CORES` after `npm build --` so that it uses the right amount of cores?
