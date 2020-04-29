From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filezilla: 3.46.3 -> 3.48.0
Date: Wed, 29 Apr 2020 04:57:24 +0000
Message-ID: <86217.c620988474@nixpkgs.nixlore.dev>
In-Reply-To: <86217@nixpkgs.nixlore.dev>
References: <86217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86217#issuecomment-620988474
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so I was building against unstable (where it works) whereas master breaks due to af87f13d0c9 as `meson.build` in the upstream gtk package wasn't updated. Great.

If you want to try it out, you need to rebase against unstable. We need to get gtk3 fixed.
