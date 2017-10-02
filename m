From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Properly wrap Git commands that are implemented in Perl.
Date: Mon, 02 Oct 2017 20:06:05 +0000
Message-ID: <30001.c333649190@nixpkgs.nixlore.dev>
In-Reply-To: <30001@nixpkgs.nixlore.dev>
References: <30001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30001#issuecomment-333649190
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I agree that we might potentially have more maintenance down the road with the current approach but I am not sure if wrapping all the libexec programs is the right approach either. Another option would be to wrap the git binary itself and let it propagate the environment variables to the sub-programs.

Anyways, right now it's fixed, it will come back at the next upgrade of if it becomes too annoying to maintain.
