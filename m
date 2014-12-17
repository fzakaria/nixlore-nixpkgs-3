From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: configure samba and rsync shares with sets
Date: Wed, 17 Dec 2014 20:15:39 +0000
Message-ID: <5254.c67385837@nixpkgs.nixlore.dev>
In-Reply-To: <5254@nixpkgs.nixlore.dev>
References: <5254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5254#issuecomment-67385837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks, samba should not be affected, but its rsync that will complain that it is getting a list where it now expects a set. That should be an intuitive fix there.
