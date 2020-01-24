From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 11:16:16 +0000
Message-ID: <78373.c578089529@nixpkgs.nixlore.dev>
In-Reply-To: <78373@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#issuecomment-578089529
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we not want to keep compatibility? Provide `services.buildkite-agent`, and if it's used then create a single agent in `buildkite-agents` (and perhaps show a warning that the option is soon to be removed)?
