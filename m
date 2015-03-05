From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking version on the channel
Date: Thu, 05 Mar 2015 16:58:46 +0000
Message-ID: <3609.c77402965@nixpkgs.nixlore.dev>
In-Reply-To: <3609@nixpkgs.nixlore.dev>
References: <3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3609#issuecomment-77402965
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this easier for users, we can add

```
git remote add channels git://github.com/NixOS/nixpkgs-channels.git
```

to `nixos-checkout`.
