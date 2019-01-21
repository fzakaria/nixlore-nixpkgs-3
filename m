From: "swamp-agr" <swamp-agr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskel: error build package insert-ordered-containers and uri-bytestring
Date: Mon, 21 Jan 2019 15:38:59 +0000
Message-ID: <53067.c456115063@nixpkgs.nixlore.dev>
In-Reply-To: <53067@nixpkgs.nixlore.dev>
References: <53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53067#issuecomment-456115063
X-GitHub-Login: swamp-agr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with `insert-ordered-containers` confirmed on Darwin: `tasty >=0.10.1.2 && <1.2`. During installation following line appeared:
```
Replace Cabal file with edited version from http://hackage.haskell.org/package/insert-ordered-containers-0.2.1.0/revision/9.cabal.
```
According to `hackage` old constraint (`tasty < 1.2`) still there.

According to https://github.com/phadej/insert-ordered-containers/issues/27#issuecomment-450973496 version bump declined as an option. Is it possible to disable tests during package installation?
