From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.4.0 -> 0.4.1
Date: Wed, 01 Apr 2020 17:46:28 +0000
Message-ID: <83777.c607395612@nixpkgs.nixlore.dev>
In-Reply-To: <83777@nixpkgs.nixlore.dev>
References: <83777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83777#issuecomment-607395612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not affect Nix since we do not use it with setuid but it cannot hurt. Thanks for reminding me, backported:
```
[release-20.03 734b84c4413] bubblewrap: 0.4.0 -> 0.4.1
 Author: zowoq <59103226+zowoq@users.noreply.github.com>
 Date: Mon Mar 30 23:47:15 2020 +1000
 1 file changed, 4 insertions(+), 4 deletions(-)
```
