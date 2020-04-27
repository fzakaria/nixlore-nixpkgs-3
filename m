From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Mon, 27 Apr 2020 13:58:26 +0000
Message-ID: <85451.c620004019@nixpkgs.nixlore.dev>
In-Reply-To: <85451@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#issuecomment-620004019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git checkout release-20.03 && git cherry-pick -x 73e46470852753b3f3e22bf79bd4230ff0e1cdc2 && nix-shell -I nixpkgs=$PWD -p teams
```
