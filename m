From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: don't --set ASPELL_CONFIG but use --add-flags
Date: Sun, 11 Feb 2018 20:07:59 +0000
Message-ID: <34856.c364783301@nixpkgs.nixlore.dev>
In-Reply-To: <34856@nixpkgs.nixlore.dev>
References: <34856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34856#issuecomment-364783301
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think it is better to have `--prefix=$out` instead. Note that requires changing the `aspell` patch.
