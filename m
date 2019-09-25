From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs: Package updates
Date: Wed, 25 Sep 2019 18:09:19 +0000
Message-ID: <69212.c535143851@nixpkgs.nixlore.dev>
In-Reply-To: <69212@nixpkgs.nixlore.dev>
References: <69212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69212#issuecomment-535143851
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken several packages due to several errors such as this:
```
error: No space left on device
```

Example of broken packages:
- `cmake-mode`
- `erlang`

Just search for `No space left on device`. I would suggest reverting this change until they are updated or update again if it is quick.
