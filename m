From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.19.2 -> 1.20.0
Date: Tue, 29 Dec 2026 17:39:30 +0000
Message-ID: <605561.c8194288310@nixpkgs.nixlore.dev>
In-Reply-To: <605561@nixpkgs.nixlore.dev>
References: <605561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605561#issuecomment-8194288310
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the unicode randomly generated each test run? 

I've found unicode path testing to be flaky in multiple packages. It's very dependent on the build host filesystem.
