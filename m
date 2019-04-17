From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtranslator: init at 3.32.0
Date: Wed, 17 Apr 2019 21:32:54 +0000
Message-ID: <59746.c484269651@nixpkgs.nixlore.dev>
In-Reply-To: <59746@nixpkgs.nixlore.dev>
References: <59746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59746#issuecomment-484269651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now CI does not like harfbuzz:

```
fixed-output derivation produced path '/nix/store/w3n916nvkx6zrqjmgy0mr6frm45sxsms-harfbuzz-2.4.0.tar.bz2' with sha256 hash '0vrkvdlmihdg62a4c6h5kx27khc33xmb95l50zgnwnavvpwyyw5l' instead of the expected hash '11a3kq3m6mgyjymgrmacr3h562qmmy2f6rc6wcj21mwv31j0avrk'
```
