From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: move .dll.a* outputs to $lib
Date: Mon, 23 Mar 2020 21:36:36 +0000
Message-ID: <83181.r379840940@nixpkgs.nixlore.dev>
In-Reply-To: <83181@nixpkgs.nixlore.dev>
References: <83181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83181#pullrequestreview-379840940
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh, I see, the `.la` files were patched to reference `$lib`. I don't know why I assumed the `cc_solib` change was the cause.

Reviewed-by: lopsided98 <lopsided98@users.noreply.github.com>
