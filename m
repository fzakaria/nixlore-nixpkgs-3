From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Sun, 05 Jul 2020 10:10:45 +0000
Message-ID: <83021.c653868801@nixpkgs.nixlore.dev>
In-Reply-To: <83021@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#issuecomment-653868801
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git rebase --onto origin/master HEAD~7` that should take the last 7 commits and put them on top of master. Not sure how merge conflicts do or don't factor into this, so take the command with a grain of salt

Thanks for advice @jonringer unfortunately that did not work but the following approach seems to work: https://stackoverflow.com/a/53336320/5073290 even when you have merges in-between actual commits
