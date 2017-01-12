From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Thu, 12 Jan 2017 12:52:34 +0000
Message-ID: <20836.c272155735@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-272155735
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Having a process soon helps us in a few weeks.

Process is expensive per se, it takes effort to run. 

I remember that half a year ago with 50 committers we observed growing
backlog of easy-to-review PRs. Why will it be better with only 10 
trusted people? If you start relying on reviewers to ACK only good 
stuff, make sure you do not get a situation that is even easier to 
manipulate while also increasing the load.

And load increases backlog and backlog decreases eagerness of people to
join.
