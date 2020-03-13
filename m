From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.10.1 -> 0.11.1
Date: Fri, 13 Mar 2020 18:28:16 +0000
Message-ID: <82493.r374524085@nixpkgs.nixlore.dev>
In-Reply-To: <82493@nixpkgs.nixlore.dev>
References: <82493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82493#pullrequestreview-374524085
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change on our side is minor (version bump).

Should be good to go, I'll test building and whether binaries start ok locally.

edit:

- ran locally nix-build -A atlantis https://github.com/r-ryantm/nixpkgs/archive/d5c2e72f8b3d27a5f782fb957be11edb5fd4a72e.tar.gz
- tested if binaries run (they do)

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
