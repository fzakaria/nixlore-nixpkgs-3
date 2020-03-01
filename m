From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler from bundlerEnv.wrappedRuby fails with uninitialized constant Bundler::FeatureFlag
Date: Sun, 01 Mar 2020 15:15:40 +0000
Message-ID: <78242.c593108359@nixpkgs.nixlore.dev>
In-Reply-To: <78242@nixpkgs.nixlore.dev>
References: <78242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78242#issuecomment-593108359
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for fixing this specific issue is https://github.com/NixOS/nixpkgs/pull/81442 but there will be more work to upgrade all the lockfiles to the new version as well.
