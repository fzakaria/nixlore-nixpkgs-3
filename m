From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagainijisho: fix build with sqlite 3.54
Date: Mon, 21 Dec 2026 16:37:48 +0000
Message-ID: <605401.c7919321746@nixpkgs.nixlore.dev>
In-Reply-To: <605401@nixpkgs.nixlore.dev>
References: <605401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605401#issuecomment-7919321746
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already https://github.com/Gnurou/tagainijisho/pull/283.

My patch here is simpler: just disable the broken test without trying to fix them. I believe that to be worth contributing upstream, the patch should actually fix things. E.g., there are other assertions that succeed but that might be by accident as well.
