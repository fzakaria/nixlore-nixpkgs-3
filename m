From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 01:27:36 +0000
Message-ID: <83909.c606972640@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-606972640
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I missed an unquoted string (most likely within a list or as a sub field) please let me know as well, and I will quote it.  But the goal of this PR isn't necessarily 100% coverage, it's 99%+ to help others form good habits / avoid bad habits.  This PR is probably too huge to aim for completely perfection in a realistic time frame.
