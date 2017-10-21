From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Sat, 21 Oct 2017 06:59:47 +0000
Message-ID: <30629.c338369289@nixpkgs.nixlore.dev>
In-Reply-To: <30629@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#issuecomment-338369289
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in these cases you could probably just redo a commit and force push it again, so it would probably trigger a new ci build. Or in this particular case, you could also squash all those extra 'fixup' commits into one, which would probably trigger it too (and cause it'd probably be nice to squash them anyway). But of course doing these just to trigger ci builds is not ideal so I wouldn't consider them actual solutions to you question.

I should make it clear that I don't have commit access to the repo, so I can't merge this, I just wanted to help with reviewing simple issues to the PR. Also sometimes the CI builds fail due to unrelated reasons, but the packages still get accepted so I don't think it's a hard requirement to have the checks pass, but of course it is helpful to see it. FWIW to anyone reading, the two linux builds seems to pass and it looks like the mac one just seems to have been hung indefinitely somehow, and in addition travis has decided to not start any new builds, because the latest one got 'autocancelled'.
