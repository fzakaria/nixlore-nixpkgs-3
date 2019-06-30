From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: apply systemd-stable 242 backports
Date: Sun, 30 Jun 2019 11:54:55 +0000
Message-ID: <63784.c507030084@nixpkgs.nixlore.dev>
In-Reply-To: <63784@nixpkgs.nixlore.dev>
References: <63784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63784#issuecomment-507030084
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It shows the same issues as before (with the other systemd bump that was merged a while ago).
>
> What do you mean by that? 

That we had 41 tests failing before and 41 tests failing right now. All others seem good.

> This one should (among other things) fix the `ListenPort` of wireguard links configured through systemd-networkd.

Then we should probably add tests for that?
