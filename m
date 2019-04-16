From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3
Date: Tue, 16 Apr 2019 22:26:12 +0000
Message-ID: <59431.c483866955@nixpkgs.nixlore.dev>
In-Reply-To: <59431@nixpkgs.nixlore.dev>
References: <59431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59431#issuecomment-483866955
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda ok, I've fixed up WebOb & routes to accommodate the switch of `pygal` to `pytest_3`. I had to create a `pytestrunner_pytest_3` to go with it though.

There are still downstream rebuilds that don't build, but only those that were already broken.

Noting that there are so many rebuilds, should this be targeted at `staging` instead of `master`?
