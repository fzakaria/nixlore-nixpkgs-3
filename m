From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: implement `systemd.services.dataPrefix`, add a few example modules using this
Date: Mon, 07 Apr 2014 21:16:54 +0000
Message-ID: <2165.c39784850@nixpkgs.nixlore.dev>
In-Reply-To: <2165@nixpkgs.nixlore.dev>
References: <2165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2165#issuecomment-39784850
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i set `visible = false`, the idea is that this gets merged so it can be used be other developers and in other modules. If you think this should be placed somewhere else or renamed i'm willing to do so, i had no better idea then in `systemd.services.dataPrefix`.
