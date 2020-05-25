From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Mon, 25 May 2020 07:29:20 +0000
Message-ID: <87821.c633424072@nixpkgs.nixlore.dev>
In-Reply-To: <87821@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#issuecomment-633424072
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nix-prefetch-docker`, I've opened https://github.com/NixOS/nixpkgs/pull/88856 to fix it.
