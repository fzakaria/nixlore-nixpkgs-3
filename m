From: "J0schu" <J0schu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: allow profiles without a mode
Date: Tue, 29 Dec 2026 19:40:58 +0000
Message-ID: <560656.c8197627715@nixpkgs.nixlore.dev>
In-Reply-To: <560656@nixpkgs.nixlore.dev>
References: <560656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560656#issuecomment-8197627715
X-GitHub-Login: J0schu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! Since the bug is in autorandr itself, in my opinion it would make more sense to fix it upstream rather than patching it here. As far as I can see it isn't fixed there yet, and I couldn't find a PR for it either.
