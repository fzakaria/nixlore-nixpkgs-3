From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler from bundlerEnv.wrappedRuby fails with uninitialized constant Bundler::FeatureFlag
Date: Sat, 15 Feb 2020 15:21:27 +0000
Message-ID: <78242.c586600257@nixpkgs.nixlore.dev>
In-Reply-To: <78242@nixpkgs.nixlore.dev>
References: <78242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78242#issuecomment-586600257
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash do you know many `ruby` applications are impacted by this?

I haven't found the time to take a good look at this yet sorry. I ran into it trying to upgrade a project from 2.6 to 2.7. I see in your stack trace for redmine that it, or a very similar issue, also affects 2.5.
