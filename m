From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: fix startup issue
Date: Sun, 23 Apr 2017 15:33:49 +0000
Message-ID: <25128.c296451434@nixpkgs.nixlore.dev>
In-Reply-To: <25128@nixpkgs.nixlore.dev>
References: <25128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25128#issuecomment-296451434
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will Dietz <notifications@github.com> writes:
> I don't remember the details of how this is used but I seem to recall not changing permissions of existing directory might be important? Dunno.

The original patch wasn't working with existing directories either when
I tried it. I had to delete the dir and then it worked.
