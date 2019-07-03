From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 02:30:30 +0000
Message-ID: <64221.r257233599@nixpkgs.nixlore.dev>
In-Reply-To: <64221@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#pullrequestreview-257233599
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would move the disable logic into the nix expression, rather than in the top-level listing
