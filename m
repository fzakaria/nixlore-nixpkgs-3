From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloursum: fix darwin build
Date: Sun, 10 Nov 2019 15:53:09 +0000
Message-ID: <73132.c552207013@nixpkgs.nixlore.dev>
In-Reply-To: <73132@nixpkgs.nixlore.dev>
References: <73132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73132#issuecomment-552207013
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dywedir! I'm not knowledgeable about darwin, so could you explain what was the problem and what does `Security` do? The nixpkgs manual doesn't mention it, and by grepping nixpkgs I was only able to find `security-setup-hook.sh`, which seems to deal with warnings only.
