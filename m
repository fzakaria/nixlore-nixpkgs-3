From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.11] dux-shell: patch security fixes from 2.2.0
Date: Mon, 28 Dec 2026 23:01:24 +0000
Message-ID: <608090.c8167137501@nixpkgs.nixlore.dev>
In-Reply-To: <608090@nixpkgs.nixlore.dev>
References: <608090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608090#issuecomment-8167137501
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > 2.2.0 also adds the new dux-qt-runtime dependency, not present in release-26.11
> > 
> > 
> > We can backport that too.
> 
> Do you want to backport 2.2.0 entirely?

If there are no major breaking changes, yes. It's gonna make maintenance easier down the line.
