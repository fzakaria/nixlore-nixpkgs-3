From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Mon, 23 Apr 2018 21:11:41 +0000
Message-ID: <39285.c383724640@nixpkgs.nixlore.dev>
In-Reply-To: <39285@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#issuecomment-383724640
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I tried that upfront when I was also testing matrix-synapse manually, but when I execute the tests I get trapped in a strange endless loop that I'm failing to debug, repeatedly trying to start the synapse service all over the place.

As I could not find problems during manual testing and the tests seem to work for @GrahamcOfBorg, I assume this is a local problem. (Might be because my NixOS host is a VM, and then having VMs inside VMs is causing problems, or so? :thinking:)

But as the test success/fail score is 1:1 between me and @GrahamcOfBorg, could anybody else try to reproduce whether the tests work or fail, so that we can select a winner?
