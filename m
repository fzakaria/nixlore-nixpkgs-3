From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Wed, 17 Aug 2016 18:30:26 +0000
Message-ID: <17699.c240504003@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-240504003
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each package that you touch needs to be a commit of its own.
You seem to touch rather important packages like funcsigs and mock. Therefore, it tries to rebuild almost everything.

As soon as you've separated everything in logical commits I'll take out those and test them separately.
