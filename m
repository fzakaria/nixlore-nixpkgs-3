From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 27 Apr 2018 07:58:51 +0000
Message-ID: <26350.c384895693@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#issuecomment-384895693
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone here wants to take a shot at doing an agent V6 upgrade and refactoring the available NixOS options, please ping me. I've started making a Nix package, however the build process for the agent is quite frankly insane and I've lost a whole bunch of soul fragments to it so far.

We have production boxes using Datadog and the current agent version (5) is starting to cause issues for us due to lacking features and whatnot.
