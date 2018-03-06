From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt: init at 2016-1-17 (last official stable)
Date: Tue, 06 Mar 2018 14:07:33 +0000
Message-ID: <36343.c370792054@nixpkgs.nixlore.dev>
In-Reply-To: <36343@nixpkgs.nixlore.dev>
References: <36343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36343#issuecomment-370792054
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. It've tryied and it works well on my NixOS machine. Indeed, it can't use libraries from your host since it doen't use the ld program of your host.
@bignaux one last thing, can you just clean the commit message (just keep the first line)?
