From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Mon, 16 Mar 2020 19:16:03 +0000
Message-ID: <75584.c599714981@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-599714981
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope! Change of plan, see https://github.com/NixOS/rfcs/pull/42#issuecomment-599714033 and https://github.com/NixOS/nixpkgs/pull/82743, which allows for a much nicer way to implement the RFC, removing a lot of complexity from this PR. So I think the plan is:
- Finish https://github.com/NixOS/nixpkgs/pull/82743
- Finish this PR (this is independent to above PR)
- Incorporate changes from both PR's into the RFC (NixOS/rfcs#42)
- RFC is accepted, both PR's are merged
