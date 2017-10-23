From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Mon, 23 Oct 2017 13:47:27 +0000
Message-ID: <29952.c338664292@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#issuecomment-338664292
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 As release manager, I regularly go through the changes in master and pick relevant fixes to the release branch. Unfortunately, I was a bit busy the last few weeks so I wasn't also monitoring incoming pull requests. Sorry about that.

There isn't any kind of notification from github when commits are picked. However, if a PR or issue is mentioned in the commit message, cherry-picking the commit triggers a message. No notification via email, though.

After trying to merge this, there is no diff to release-17.09, so we can safely close this. Thanks a lot for your efforts!
