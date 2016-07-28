From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust1git: 2016-04-27 -> 2016-07-19
Date: Thu, 28 Jul 2016 12:49:43 +0000
Message-ID: <17282.c235884664@nixpkgs.nixlore.dev>
In-Reply-To: <17282@nixpkgs.nixlore.dev>
References: <17282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17282#issuecomment-235884664
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas It builds and works on `unstable`  `125ffff`, or at least my branch based on that.
I'll investigate further.
I'm not in Berlin anymore, so I won't be attending the meetup, but maybe we can fix it on IRC?

@FRidh The error is while trying to build some of my DSP, doing `faust2jaqt`, which is part of `faust2`. So IOW this is code that was not changed by this PR, so a missing dependency seems unlikely to be the problem.
The reason these DSP's get built in the first place is because they also use `faust2lv2gui`, which has `faust1git`.
