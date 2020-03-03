From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix build
Date: Tue, 03 Mar 2020 17:17:16 +0000
Message-ID: <81506.c594065512@nixpkgs.nixlore.dev>
In-Reply-To: <81506@nixpkgs.nixlore.dev>
References: <81506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81506#issuecomment-594065512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't see this soon enough, it fixes #81636 
But I think this should be done in upstream or by setting the version in default.nix, because deps.nix is automatically generated.
