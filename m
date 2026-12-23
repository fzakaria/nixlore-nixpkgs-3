From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tinyconfig: fix kernel builder no modules build path
Date: Wed, 23 Dec 2026 17:25:19 +0000
Message-ID: <606403.c8002071549@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403#issuecomment-8002071549
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beviu ahhh, that makes sense. So my change is totally ill-informed. Thank you all for the prompt responses. I'll drop my "fix" but keep the tinyconfig package, as I think this is a neat way of detecting regression over the no-module kernel build.
