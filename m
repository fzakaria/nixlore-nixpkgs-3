From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 4.14.8 -> 4.14.9
Date: Fri, 29 Dec 2017 11:09:47 +0000
Message-ID: <33049.c354432442@nixpkgs.nixlore.dev>
In-Reply-To: <33049@nixpkgs.nixlore.dev>
References: <33049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33049#issuecomment-354432442
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.14.10 is already in review phase. Deadline to report regression (since .9) is today 16:45 UTC.

Best practice should be to test all the out-of-tree (potentially lacking behind) kernel modules before bumping the release? I would strictly advice against reverting this as it also fixes some security issues and reverting those fixes would send a pretty neat message.

Anyway: In which way did they break? Do you have some output? Those should be fixed if possible. It most likely is due to back ports from 4.15.
