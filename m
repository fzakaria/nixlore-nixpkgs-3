From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: get rid of `--prefix PYTHONPATH`
Date: Sun, 04 Mar 2018 15:47:55 +0000
Message-ID: <22688.c370239194@nixpkgs.nixlore.dev>
In-Reply-To: <22688@nixpkgs.nixlore.dev>
References: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688#issuecomment-370239194
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--set` overwrites `PYTHONPATH`, `--prefix` extends it. See [make-wrapper.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L13).
