From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin ffmpeg
Date: Tue, 12 Apr 2016 22:12:34 +0000
Message-ID: <14036.c209125188@nixpkgs.nixlore.dev>
In-Reply-To: <14036@nixpkgs.nixlore.dev>
References: <14036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14036#issuecomment-209125188
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, reading over this patch, it looks like it will only affect darwin builds; am I reading that right?
Looks like there's an evaluation error, though. Fix that and I'll merge this.

Btw., I think the reason darwin PRs tend to stall is lack of darwin people with commit access; perhaps you ought to ask for it?
