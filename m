From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Wed, 13 Jun 2018 13:23:07 +0000
Message-ID: <41894.r128372532@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#pullrequestreview-128372532
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently rpy2 2.9.x doesn't support python2 anymore:
```
rpy2 is no longer supporting Python < 3. Consider using an older rpy2 release when using an older Python release.
```
So we should probably keep a 2.8.x version around. And mark 2.9.x as python3 only.
