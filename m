From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: patch to fix compile error if Boost > 1.55
Date: Wed, 27 Nov 2019 00:59:55 +0000
Message-ID: <74251.c558881431@nixpkgs.nixlore.dev>
In-Reply-To: <74251@nixpkgs.nixlore.dev>
References: <74251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74251#issuecomment-558881431
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `nix-build -A slic3r` and `nix-build -E 'with (import ./default.nix {}); slic3r.override { boost = boost155; }'` build and run now. I think this is ready to merge.
