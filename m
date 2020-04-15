From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.25.1 -> 2.25.3 [security]
Date: Wed, 15 Apr 2020 14:04:23 +0000
Message-ID: <85277.c614060355@nixpkgs.nixlore.dev>
In-Reply-To: <85277@nixpkgs.nixlore.dev>
References: <85277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85277#issuecomment-614060355
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to decide whether stable should directly switch to 2.26.1 as well (backporting #85263) or whether this PR gets into release-19.09 and release-20.03, while #85263 goes into master.

/cc @worldofpeace @disassembler as release managers
