From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-journald: fix CVE-2018-16864 and CVE-2018-16865
Date: Mon, 14 Jan 2019 04:01:06 +0000
Message-ID: <53755.c453897600@nixpkgs.nixlore.dev>
In-Reply-To: <53755@nixpkgs.nixlore.dev>
References: <53755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53755#issuecomment-453897600
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the bump shouldn't be intrusive at all. I've just cherry-picked the commits that fix the CVE and not the stable tree or the other commits from the PR. I see you've already pushed it to `staging-18.09`, thanks!
