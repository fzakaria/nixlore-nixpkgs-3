From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remounting ZFS read-only returns exit status 128
Date: Mon, 14 Nov 2016 08:45:30 +0000
Message-ID: <14783.c260278609@nixpkgs.nixlore.dev>
In-Reply-To: <14783@nixpkgs.nixlore.dev>
References: <14783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14783#issuecomment-260278609
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue with zfs. On my system `/nix/store` is a bind mount on top of zfs though.
Is this still a problem for you?
