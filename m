From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: cross compilation of glibc fails
Date: Mon, 01 Jun 2020 15:58:40 +0000
Message-ID: <80754.c636939877@nixpkgs.nixlore.dev>
In-Reply-To: <80754@nixpkgs.nixlore.dev>
References: <80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80754#issuecomment-636939877
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried testing this, but the fix has been merged to `staging` and I am not sure what is needed for this to propagate to the `unstable` Nixpkgs channel. Trying to cross-compile on `staging` fails for me with errors unrelated to this issue here, so I have trouble confirming that the fix works. From all I have seen, I would assume it does, though.
