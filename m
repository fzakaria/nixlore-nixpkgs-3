From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Thu, 21 May 2020 17:02:18 +0000
Message-ID: <88456.c632226064@nixpkgs.nixlore.dev>
In-Reply-To: <88456@nixpkgs.nixlore.dev>
References: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456#issuecomment-632226064
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asottile thanks!

> this patch also appears to be against an old version of pre-commit

yes, I believe we are blocked on v1 for now, at a minimum we need virtualenv bumped first to v20, also I'm not sure how nixpkgs supports different version in `nixpkgs.python27Packages` and in python3 so I just fixed current version of pre-commit.
