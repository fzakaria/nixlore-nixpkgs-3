From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice tests segfault on x86_64
Date: Mon, 20 Jun 2016 11:13:59 +0000
Message-ID: <15825.c227114749@nixpkgs.nixlore.dev>
In-Reply-To: <15825@nixpkgs.nixlore.dev>
References: <15825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15825#issuecomment-227114749
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So looks like there's `libreoffice-still` in nixpkgs that's meant to be the more stable, stable version. Hydra doesn't build it though. If `fresh` crashes for everyone, maybe we should have hydra build `still` instead?
