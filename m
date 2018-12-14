From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build on darwin
Date: Fri, 14 Dec 2018 17:08:10 +0000
Message-ID: <52014.c447389019@nixpkgs.nixlore.dev>
In-Reply-To: <52014@nixpkgs.nixlore.dev>
References: <52014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52014#issuecomment-447389019
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looks like it builds :)

Yeah I can change to staging, I guess I misjudged the amounts of rebuilds based on the [newly failed jobs on hydra](https://hydra.nixos.org/eval/1493931?filter=x86_64-darwin&compare=1493866&full=#tabs-now-fail) which indicated more on the order of 300ish.
