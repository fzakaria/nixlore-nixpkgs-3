From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 16:13:46 +0000
Message-ID: <60166.c486310887@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#issuecomment-486310887
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you've seen it yet @Ericson2314 but each ofborg run now comes with an evaluation performance report: https://github.com/NixOS/nixpkgs/pull/60166/checks?check_run_id=109946398 since you do some pretty core stuff, I think this report is especially relevant to you. Check it out?

_not saying your changes here need rethinking due to the results, just keep it in mind and check it out when submitting changes to see how it impacts evaluation_
