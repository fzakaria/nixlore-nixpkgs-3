From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM recently broke loging in i3
Date: Fri, 14 Apr 2017 20:03:36 +0000
Message-ID: <21353.c294225678@nixpkgs.nixlore.dev>
In-Reply-To: <21353@nixpkgs.nixlore.dev>
References: <21353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21353#issuecomment-294225678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed i3+ssdm at my side 
https://github.com/NixOS/nixpkgs/pull/23264
```bash
git fetch https://github.com/nixos/nixpkgs pull/23264/head
git cherry-pick 3cca092a35e883c041c9a1f0092042452eeb22f0
```
