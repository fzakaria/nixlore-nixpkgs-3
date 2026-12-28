From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rayforge: 1.11.2 -> 1.14.0
Date: Mon, 28 Dec 2026 16:10:59 +0000
Message-ID: <587263.c8156391968@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263#issuecomment-8156391968
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! All addressed: dropped `__structuredAttrs`, switched to `fetchFromGitHub`, removed `cargo`/`rustc` and added `meta.changelog`. Also rebased onto master.
