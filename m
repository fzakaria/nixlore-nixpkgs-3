From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove openstack
Date: Wed, 20 Sep 2017 12:01:41 +0000
Message-ID: <29491.c330830278@nixpkgs.nixlore.dev>
In-Reply-To: <29491@nixpkgs.nixlore.dev>
References: <29491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29491#issuecomment-330830278
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oslo* packages are required by tempest-lib -> sqlalchemy_migrate -> buildbot

Removing would mean a chain-reaction of removals of packages. At least buildbot received an update within the last weeks
