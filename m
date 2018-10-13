From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 13 Oct 2018 19:58:58 +0000
Message-ID: <47965.c429570808@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429570808
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like darwin needs extra `checkInputs`.

Should we use `md5sum` from `coreutils` instead of `md5` (which i don't know how to get)?
