From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Sat, 03 Nov 2018 00:49:20 +0000
Message-ID: <49658.c435547625@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435547625
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for taking care of this! :tada: 

Test looks good. I also instantiated manually, and tinkered around in the web interface a bit.

Did not yet test cloning via ssh/https (which we could probably do in the test as well, depending on how complex it is to add a test project), but the tests now do something, and don't fail anymore.

GitLab complained I should update from 11.4.3 to 11.4.4: https://about.gitlab.com/2018/11/01/critical-security-release-gitlab-11-dot-4-dot-4-released/ - will do that in a followup PR.
