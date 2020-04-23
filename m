From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srcOnly: fix invocation and document
Date: Thu, 23 Apr 2020 08:12:46 +0000
Message-ID: <85750.r398861135@nixpkgs.nixlore.dev>
In-Reply-To: <85750@nixpkgs.nixlore.dev>
References: <85750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85750#pullrequestreview-398861135
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

> The `buildInputs` argument really should be `nativeBuildInputs` if the goal is to provide some extra unpackers.

This seems reasonable, and probably deserves a followup commit. I suspect it'll break some usage, but the ripple effect there causes nixpkgs improvement if anything.

Reviewed-by: edef1c <edef1c@users.noreply.github.com>
