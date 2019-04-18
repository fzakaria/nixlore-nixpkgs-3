From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: install all outputs into the final store path
Date: Thu, 18 Apr 2019 07:05:21 +0000
Message-ID: <59487.c484382048@nixpkgs.nixlore.dev>
In-Reply-To: <59487@nixpkgs.nixlore.dev>
References: <59487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59487#issuecomment-484382048
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps
```
passthru.man = weechat.man;
```
That way it is still a separate output. Not sure if `buildEnv` would be smart enough to pick this `man` up as an output though.
