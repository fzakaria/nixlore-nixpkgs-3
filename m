From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: adding option to create databases and users
Date: Sat, 20 May 2017 22:49:53 +0000
Message-ID: <6963.c302903607@nixpkgs.nixlore.dev>
In-Reply-To: <6963@nixpkgs.nixlore.dev>
References: <6963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6963#issuecomment-302903607
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between the current `initialDatabases` and what's proposed here is that `initialDatabases` is only run at the very first start after mysql got installed, and can't be used to add more databases later.
