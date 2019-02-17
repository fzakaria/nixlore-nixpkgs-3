From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.17.5 -> 0.18.14
Date: Sun, 17 Feb 2019 16:53:05 +0000
Message-ID: <55939.c464480508@nixpkgs.nixlore.dev>
In-Reply-To: <55939@nixpkgs.nixlore.dev>
References: <55939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55939#issuecomment-464480508
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rembo10 I think in the future, it would be a good idea to improve the `installPhase`.

It just drops everything into $out, when things probably should be copied to `share/sickgear` and then symlink the executable to bin from there.
