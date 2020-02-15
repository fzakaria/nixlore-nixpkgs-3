From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler from bundlerEnv.wrappedRuby fails with uninitialized constant Bundler::FeatureFlag
Date: Sat, 15 Feb 2020 15:39:30 +0000
Message-ID: <78242.c586609797@nixpkgs.nixlore.dev>
In-Reply-To: <78242@nixpkgs.nixlore.dev>
References: <78242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78242#issuecomment-586609797
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something must've changed in the way Bundler is required... I'll try to find some time today to dig into this, but I think it's safe to upgrade it to the latest version anyway.
