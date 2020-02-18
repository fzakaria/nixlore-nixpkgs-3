From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Tue, 18 Feb 2020 23:04:34 +0000
Message-ID: <78373.c587948762@nixpkgs.nixlore.dev>
In-Reply-To: <78373@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#issuecomment-587948762
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR I get:
```
Options `services.buildkite-agents.r13y.hooksPath' and
`services.buildkite-agents.r13y.hooks.<name>' are mutually exclusive
```
but I am not specifying hooksPath, and am only specifying hooks.environment.
