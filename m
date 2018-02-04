From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sun, 04 Feb 2018 22:20:12 +0000
Message-ID: <34387.c362945063@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362945063
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I would guess that `find` lists the files in a deterministic

No. Directory entry order, i.e. pretty random, FS-dependent, and all the
other bad things.
