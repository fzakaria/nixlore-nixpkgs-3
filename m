From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llpp: 2018-03-02 -> 30
Date: Sat, 15 Dec 2018 10:46:36 +0000
Message-ID: <51313.c447559014@nixpkgs.nixlore.dev>
In-Reply-To: <51313@nixpkgs.nixlore.dev>
References: <51313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51313#issuecomment-447559014
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 41/151 Test  #45: djpeg-shared-rgb-islow-icc-cmp ....................***Failed    0.12 sec
Could not obtain MD5 sum: No such file or directory

You should either fix this (maybe it just needs `md5sum` or something), disable the tests (or that specific test) on aarch64, or mark as broken on aarch64.
