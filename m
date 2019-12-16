From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starfish: disable due to incompatible dependencies
Date: Mon, 16 Dec 2019 20:41:01 +0000
Message-ID: <75744.c566233928@nixpkgs.nixlore.dev>
In-Reply-To: <75744@nixpkgs.nixlore.dev>
References: <75744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75744#issuecomment-566233928
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifically, this line
```
scikit-image >= 0.14.0, != 0.16.0.*, != 0.16.1.*, != 0.16.2.*
```
from https://github.com/spacetx/starfish/blob/185faa6bcdb413cea8370a5ca84c8c0cd13d1989/REQUIREMENTS.txt#L17
