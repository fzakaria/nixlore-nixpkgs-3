From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix determinism with leaveDotGit
Date: Sat, 01 Nov 2014 18:52:45 +0000
Message-ID: <4767.c61378790@nixpkgs.nixlore.dev>
In-Reply-To: <4767@nixpkgs.nixlore.dev>
References: <4767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4767#issuecomment-61378790
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more possible source of non-determinism: origin/HEAD. Will do some testing...
