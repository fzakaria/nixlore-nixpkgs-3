From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Tue, 20 Oct 2020 07:54:13 +0000
Message-ID: <70474.c712666618@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-712666618
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Personally I'd suggest to skip 9.1 and just go straight to 9.2, which is in the release-candidate phase and should be released soon-ish. It has some additional patches for better compatibility. Then I'd go straight to python3, which should be easier at this point. Some of the current hacks can probably be removed.

As can be seen in this thread, I don't really have the time and motivation to be the main sage maintainer anymore. I might do another update to 9.2 to get it working again, but it would probably break again soon enough. I don't really use it myself anymore, and I think a maintainer with an actual use-case would be able to do a better job.

Are you or anybody else in this thread willing to help out? You could take over the main sage maintenance while I would take more of an advisory role.

Its a significant commitment. I have some hope that the maintenance burden has become a little easier since 8.9 (due to the python3 change and a bigger upstream emphasis on packaging), but keeping sage running still takes quite some effort. Too much effort for me alone.
