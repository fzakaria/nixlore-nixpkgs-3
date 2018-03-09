From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumping ATS2 version form 0.3.7 to 0.3.9
Date: Fri, 09 Mar 2018 00:29:49 +0000
Message-ID: <36552.c371672588@nixpkgs.nixlore.dev>
In-Reply-To: <36552@nixpkgs.nixlore.dev>
References: <36552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36552#issuecomment-371672588
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @7c6f434c ,

1. Right, I had only meant to do Ubuntu at the time.
2. I'll try to remember to revise the commit message
3. I had in fact already checked for `NIX_CONF_DIR` and `/etc/nix/nix.conf`; the former wasn't set and the latter didn't exist - so it sounds like I'll need to make one. Regarding the template, I just meant include a link to something to get one up to speed quickly on what they need to do to test pkg changes locally. I hope that makes sense.
