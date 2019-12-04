From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Wed, 04 Dec 2019 02:02:49 +0000
Message-ID: <74242.c561441348@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-561441348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I think moving some of these things into other PRs may help on being able to review the changes in a timely manner, some of things that can be refactored to other PRs because they don't rely on other cinnamon packages:

- add to maintainers list
- xapp
- cinnamon-old/cjs
- cinnamon/cjs
- cinnamon/muffin
- cinnamon-control-center
- cinnamon-menus
- cinnamon-screen-saver'

if i were to do a thorough review of this PR, it would be very difficult to adhere to CONTRIBUTING standards
