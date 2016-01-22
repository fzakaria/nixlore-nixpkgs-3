From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install less so `aws help` outputs help docs
Date: Fri, 22 Jan 2016 17:35:06 +0000
Message-ID: <12549.c173987313@nixpkgs.nixlore.dev>
In-Reply-To: <12549@nixpkgs.nixlore.dev>
References: <12549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12549#issuecomment-173987313
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, another "oh": Just noticed that `awscli` was moved to `pythonPackages` on master.

I've just gone ahead and pushed your commit (fixed for changes on master) to master and cherry-picked to release. No need to open another pull request (we have enough of those coming in :panda_face:).

Thanks for your contribution! :beers:
