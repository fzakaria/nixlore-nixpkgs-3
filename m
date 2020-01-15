From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpart: 1.1.0 -> 1.2.0
Date: Wed, 15 Jan 2020 14:20:32 +0000
Message-ID: <77767.c574680137@nixpkgs.nixlore.dev>
In-Reply-To: <77767@nixpkgs.nixlore.dev>
References: <77767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77767#issuecomment-574680137
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, FWIW.

Consider adding this commit, adds `fts` to fix with musl: 109ef2d0f6ef4fa46f6f3159df3ef3acc1e502a4 .  Needed regardless of update but noticed while testing.
