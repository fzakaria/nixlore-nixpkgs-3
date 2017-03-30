From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: Handle overriding knownPlugins betters.
Date: Thu, 30 Mar 2017 11:29:48 +0000
Message-ID: <24353.c290383556@nixpkgs.nixlore.dev>
In-Reply-To: <24353@nixpkgs.nixlore.dev>
References: <24353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24353#issuecomment-290383556
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unlmtd waiting until unstable is released again.

Or revert the two commits mentioned in the initial message, based on 6e0b7273a230b55433fe9ae2799fc53f2b33f8dc:

```bash
git checkout -b own-unstable-channel-branch 6e0b7273a230b55433fe9ae2799fc53f2b33f8dc
git revert 4b9ec73288288a693576795494705f42a626fadd
git revert dcab4279083a4c04c5d64d40eda3a98e903085b9
```
