From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ntfy
Date: Mon, 14 Mar 2016 16:11:15 +0000
Message-ID: <13894.c196388130@nixpkgs.nixlore.dev>
In-Reply-To: <13894@nixpkgs.nixlore.dev>
References: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894#issuecomment-196388130
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I agree that this build should fail. I just try to find a way to make sure that I don't introduce similar issues in the future. I passed 3 false positives on the way and I get info about failure few days after merge. If I knew about it before we could save your time. But it's more general CI issue than this PR.

Thx for your work on this :+1: 

@globin finally, I get failing build after I change it in NixOS config. Why is it disabled by default?
