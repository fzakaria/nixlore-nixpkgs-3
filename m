From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.26.2 -> 0.28.1
Date: Tue, 15 Dec 2026 15:45:09 +0000
Message-ID: <597234.r6354623955@nixpkgs.nixlore.dev>
In-Reply-To: <597234@nixpkgs.nixlore.dev>
References: <597234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597234#pullrequestreview-6354623955
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215154509.tMIcXKb_1NyrjP0DFPqEFYGvhXZMMl9LEeXMzaw3_bE@z>

Approved.

The build failure in the nixpkgs-review posted for `aarch64-linux` is a platform mismatch which is related to linux-builder being removed locally. Binaries look fine and runs. We can always revert if there is any cause of aarch64-linux not building.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
