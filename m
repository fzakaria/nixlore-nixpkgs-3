From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: Fixes build
Date: Fri, 19 Jan 2018 11:53:00 +0000
Message-ID: <34038.c358945270@nixpkgs.nixlore.dev>
In-Reply-To: <34038@nixpkgs.nixlore.dev>
References: <34038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34038#issuecomment-358945270
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, finished. Git bisect says that the following commit is the first failing: https://github.com/NixOS/nixpkgs/commit/75d2a7dc4dd0dc084cbc1b47dc7f6b69566ee35c

After looking at the commit, I assume that the following line could be the problem?
https://github.com/NixOS/nixpkgs/commit/75d2a7dc4dd0dc084cbc1b47dc7f6b69566ee35c#diff-e846a595b53da93fc388a23603f424d2R17

@adisbladis @ttuegel
