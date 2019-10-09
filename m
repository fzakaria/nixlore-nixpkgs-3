From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't run flyway withouut jarDirs option
Date: Wed, 09 Oct 2019 10:37:18 +0000
Message-ID: <59687.c539944184@nixpkgs.nixlore.dev>
In-Reply-To: <59687@nixpkgs.nixlore.dev>
References: <59687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59687#issuecomment-539944184
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be solved with a PR to flyway default.nix to set the `-jarDirs`.
