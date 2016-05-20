From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: $ is used instead of # for commands that must be run as root
Date: Fri, 20 May 2016 22:42:48 +0000
Message-ID: <15073.c220735538@nixpkgs.nixlore.dev>
In-Reply-To: <15073@nixpkgs.nixlore.dev>
References: <15073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15073#issuecomment-220735538
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wlhlm adding a brief section near the beginning that establishes notation sounds like a good idea. For now, I think it suffices to introduce `$` and `#` as short-hands for user/root. It's diomatic and I think it's a clear improvement over the visually noisy warning boxes used currently. (Also: the more policy you want to add, the more we'd need to talk about it before implementing it, I think ... starting small is probably a smart move)
