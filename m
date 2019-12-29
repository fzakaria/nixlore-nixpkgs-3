From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.2.0 -> 4.3.0
Date: Sun, 29 Dec 2019 04:41:22 +0000
Message-ID: <76456.r336939540@nixpkgs.nixlore.dev>
In-Reply-To: <76456@nixpkgs.nixlore.dev>
References: <76456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76456#pullrequestreview-336939540
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In case this confuses others:
nix-review pr 76456 produces a wolf-4.3.0 with no files

-dev -lib -doc are populated with their respective items.

Version bump. Builds on NixOS. Did not conduct a security review of the bump.

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
