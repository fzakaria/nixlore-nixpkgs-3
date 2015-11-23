From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 12:47:38 +0000
Message-ID: <11224.c158925035@nixpkgs.nixlore.dev>
In-Reply-To: <11224@nixpkgs.nixlore.dev>
References: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224#issuecomment-158925035
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the example config (`sddm --example-config`) works, but one line is questionable:

```
# Hidden users
HideUsers=nixbld1,nixbld2翹▒,닰t댠t,1,욘췓翹 ,뢀뮮翿,,
```

That looks garbled to me, like it's the source of the corrupted list message.
