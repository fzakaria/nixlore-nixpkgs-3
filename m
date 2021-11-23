From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 23 Nov 2021 09:46:49 +0000
Message-ID: <79303.c976342053@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-976342053
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, `NIX_CFLAGS_COMPILE` carries some `-frandom-seed=0czq9rsaa1` value which hints for the sake of reproducibility we cannot remove `NIX_CFLAGS_COMPILE` (fully).
