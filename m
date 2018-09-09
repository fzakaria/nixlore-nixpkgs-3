From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package update required: Datadog version 6
Date: Sun, 09 Sep 2018 05:12:53 +0000
Message-ID: <46142.c419691550@nixpkgs.nixlore.dev>
In-Reply-To: <46142@nixpkgs.nixlore.dev>
References: <46142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46142#issuecomment-419691550
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I didn't even know that feature existed.

I can't really work it out.

I think the process collection is meant to be built into `cmd/agent` rather than be a separate program.
There is a doc which alludes to enabling certain features in the agent: [docs/dev/agent_build.md](https://github.com/DataDog/datadog-agent/blob/master/docs/dev/agent_build.md).

It could maybe be a missing dependency because I ended up having to set up `deps.nix` manually.
