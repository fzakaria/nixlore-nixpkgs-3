From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update wavesurfer
Date: Wed, 09 Jan 2019 21:59:22 +0000
Message-ID: <53584.r190956888@nixpkgs.nixlore.dev>
In-Reply-To: <53584@nixpkgs.nixlore.dev>
References: <53584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53584#pullrequestreview-190956888
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to fix meta:

* `snack.meta.broken = true` needs to be removed
* `wavesurfer.meta.license` needs to be set as a value from `stdenv.lib.licenses.*`
* `snack.meta.platforms` and `wavesurfer.meta.platforms` need to be set

See https://nixos.org/nixpkgs/manual/#chap-meta for more information
