From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 13:44:31 +0000
Message-ID: <78373.c578135201@nixpkgs.nixlore.dev>
In-Reply-To: <78373@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#issuecomment-578135201
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we not want to keep compatibility? Provide services.buildkite-agent, and if it's used then create a single agent in buildkite-agents (and perhaps show a warning that the option is soon to be removed)?

I'm fine with some breaking changes, if they're documented in the release notes and remove some cruft. We did some other updates when moving to buildkite 3, so I'd expect people to take a look at the release notes anyway and update their configuration.
