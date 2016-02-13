From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Sat, 13 Feb 2016 13:46:18 +0000
Message-ID: <12572.c183667727@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-183667727
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that will really solve problem as I believe the issue stems from how the PR is built. Maybe Circle has higher resource limits but the way PRs get built is currently hugely inefficient. If you aren't subscribed to the mailing list you can see my message with the details online.

http://lists.science.uu.nl/pipermail/nix-dev/2016-February/019494.html

Until I get some responses I will just keep submitting this for CI (once the backlog has been consumed) hoping I win the "What has been merged recently?" lottery.
