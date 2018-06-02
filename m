From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170429 -> split (into three versions)
Date: Sat, 02 Jun 2018 11:21:28 +0000
Message-ID: <25771.c394079759@nixpkgs.nixlore.dev>
In-Reply-To: <25771@nixpkgs.nixlore.dev>
References: <25771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25771#issuecomment-394079759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://gitlab.com/amiloradovsky/planner/commit/23699814d5cc425b89baa20236a802f28dca7c2c has been merged upstream, so unofficial is no longer needed. It does not make much sense sense to publish ancient stable versions, I would just bump the `rev` of `planner` and add the extra features there.
