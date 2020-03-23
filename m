From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Mon, 23 Mar 2020 16:56:36 +0000
Message-ID: <82410.c602726991@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-602726991
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably need to collapse these 5 commits into 2, each with the correct commit message. Builds for me though.

Result of `nixpkgs-review pr 82410` [1](https://github.com/Mic92/nixpkgs-review)

  7 package failed to build:
- python27Packages.osqp
  - python37Packages.cvxpy
  - python37Packages.osqp
  - python37Packages.scikit-survival
  - python38Packages.cvxpy
  - python38Packages.osqp
  - python38Packages.scikit-survival
