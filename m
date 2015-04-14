From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Tue, 14 Apr 2015 15:27:07 +0000
Message-ID: <4347.c92908943@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-92908943
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I managed to patch Qt5.3 so that it uses all the directories in $XDG_CONFIG_DIRS.  Fortunately, it's a small patch -- unfortunately, it's not pretty, but the original code isn't pretty either...
Anyhow, I'll create a separate pull request for that in the next few days.  I don't have enough space in my root partition to update my system to the latest nixpkgs, so I'll try it out on a virtual machine first.
