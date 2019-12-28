From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.0.3 -> 3.1.1
Date: Sat, 28 Dec 2019 12:41:53 +0000
Message-ID: <76384.c569413757@nixpkgs.nixlore.dev>
In-Reply-To: <76384@nixpkgs.nixlore.dev>
References: <76384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76384#issuecomment-569413757
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should do the trick.
```
  buildInputs = oldAttrs.buildInputs ++ [ xorg.libXtst ];
```
