From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: rustPlatform: 8-27 -> 9-12
Date: Sat, 17 Sep 2016 11:34:57 +0000
Message-ID: <18547.c247764576@nixpkgs.nixlore.dev>
In-Reply-To: <18547@nixpkgs.nixlore.dev>
References: <18547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18547#issuecomment-247764576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mckeankylej

If you do `git pull --rebase` instead of `git pull` you will not get these merge commits.
Then you can create new pull request branches with `git checkout -b <name>`
and use `git rebase -i HEAD^^^^` to only include those patches which are relevant for this pull request.
