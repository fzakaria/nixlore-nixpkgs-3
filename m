From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated Arduino to 1.6.0
Date: Fri, 06 Mar 2015 18:03:58 +0000
Message-ID: <6657.c77605411@nixpkgs.nixlore.dev>
In-Reply-To: <6657@nixpkgs.nixlore.dev>
References: <6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6657#issuecomment-77605411
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dajero: Some suggestions:
- Please rework your PR so that each commit does one logical change.
- Prefix commit message with package name; makes it easier to skim through git history.
- Write commit messages in imperative style (e.g. "update" instead of "updated"). This matches commit messages by git from commands such as git merge and git revert.
- Add descriptive commit messages, so that one doesn't have to refer to github to know the context I'm thinking particularly about the RPATH stuff you mention here... what's currently wrong? Do you have an example of a failure?
