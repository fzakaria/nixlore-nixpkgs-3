From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix doctest matrix_double_dense is_unitary
Date: Thu, 30 Apr 2020 16:56:19 +0000
Message-ID: <86274.c621976967@nixpkgs.nixlore.dev>
In-Reply-To: <86274@nixpkgs.nixlore.dev>
References: <86274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86274#issuecomment-621976967
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe also mention the blas change responsible for the error or just link this PR. As a general rule of thumb, whoever reads the `.nix` file should have enough context to determine why a patch was added and when it can be removed.
