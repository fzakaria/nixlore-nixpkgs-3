From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Mon, 26 Mar 2018 18:40:34 +0000
Message-ID: <37810.c376269382@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376269382
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay to go ahead with this while waiting on #35551? That seems stalled for a bit since it's a bigger change where this is a minor update + fix that doesn't impact non-musl.

(that PR seems to also require building various selinux bits that need to be updated, see #36978).
