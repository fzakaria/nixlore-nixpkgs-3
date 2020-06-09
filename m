From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Tue, 09 Jun 2020 10:11:03 +0000
Message-ID: <79391.c641187422@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-641187422
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64 on Hydra was being overwhelmed, so I cancelled those builds for this branch

Ok, thanks. If this will last longer, it's fine to remove `aarch64-linux` from the jobset. We can add it back later on.
