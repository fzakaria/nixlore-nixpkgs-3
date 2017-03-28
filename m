From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.1.1 -> 27.2.1
Date: Tue, 28 Mar 2017 08:08:01 +0000
Message-ID: <24402.c289695168@nixpkgs.nixlore.dev>
In-Reply-To: <24402@nixpkgs.nixlore.dev>
References: <24402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24402#issuecomment-289695168
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you are at it can you fix the desktop entry?
I forgot to add
```
mkdir -p $out/share/applications
cp ${desktopItem}/share/applications/* $out/share/applications
```
to the install phase.
