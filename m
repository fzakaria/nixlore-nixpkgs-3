From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd-agent: 16.5.0-3309 -> 16.6.0-3590
Date: Wed, 10 Aug 2016 13:36:59 +0000
Message-ID: <17311.c238868516@nixpkgs.nixlore.dev>
In-Reply-To: <17311@nixpkgs.nixlore.dev>
References: <17311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17311#issuecomment-238868516
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble getting the tests to run on my nixos virtualbox VM.  Logically, the tests should work but I am unable to provide output of the working tests.  GoCD already has version 16.7.0 released.  After this PR is merged, I will be bumping the version again to keep up with GoCD.

Manual testing reveals no issues with being able to install gocd-agent or gocd-server.  I am also able to confirm that gocd-agent is able to attach to gocd-server and shows up as an Idle worker.  I did not actually test building a pipeline or running a pipeline.
