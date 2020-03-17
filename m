From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils override withAllTargets does not work
Date: Tue, 17 Mar 2020 17:22:30 +0000
Message-ID: <82792.c600196873@nixpkgs.nixlore.dev>
In-Reply-To: <82792@nixpkgs.nixlore.dev>
References: <82792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82792#issuecomment-600196873
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `enableShared = false` as well seems to be working fine. Is this expected? Then maybe the error message should somehow reflect that, if possible.
