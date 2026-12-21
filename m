From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Mon, 21 Dec 2026 10:55:58 +0000
Message-ID: <605155.c7909756010@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155#issuecomment-7909756010
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221105558.l7DEU6Y4JkQ0bpagvJbFwlCaqapzshTuCi_kZjfSy2U@z>

I started doing the updates with nix-update and when it failed building I turned to claude for fixes. I manually checked that `saxonche` does seem to be optional while making the package unfree so leaving it out seemed ok. Might break some things though, looking forward to maintainer's inputs
