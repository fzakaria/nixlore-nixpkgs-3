From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPack.STGZ_Header.sh.in should reference /bin/sh
Date: Wed, 05 Feb 2020 20:33:36 +0000
Message-ID: <79268.c582599196@nixpkgs.nixlore.dev>
In-Reply-To: <79268@nixpkgs.nixlore.dev>
References: <79268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79268#issuecomment-582599196
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dontPatchShebangs = true`  disabled this, and you probably need to manually patchShebangs any scripts that should get it.
