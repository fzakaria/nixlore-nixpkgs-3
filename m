From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Mon, 26 Nov 2018 17:45:02 +0000
Message-ID: <49682.c441731089@nixpkgs.nixlore.dev>
In-Reply-To: <49682@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#issuecomment-441731089
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c7be9f5c (gitlab-ce), posix-spawn disappeared from Gemfile.lock. I'll have a look into 32bit support on the next release including that commit.
