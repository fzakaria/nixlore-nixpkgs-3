From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Wed, 28 Sep 2016 12:12:07 +0000
Message-ID: <17988.c250149228@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-250149228
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`set -x` in `pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh`, I suppose.
