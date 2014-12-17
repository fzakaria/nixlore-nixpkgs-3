From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 12:25:04 +0000
Message-ID: <5362.c67315126@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67315126
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that I have channel branches in my git repo that seems to track the channels (that's new!):

```
git branch -r | grep channel
  origin/channels/nixos-13.10
  origin/channels/nixos-14.04
  origin/channels/nixos-14.04-small
  origin/channels/nixos-14.12
  origin/channels/nixos-14.12-small
  origin/channels/nixos-unstable
  origin/channels/nixos-unstable-small
  origin/channels/nixpkgs-unstable
```

Who added this? (Thanks, I've been silently wishing for this feature for > 1 year.) I guess that makes this PR obsolete?
