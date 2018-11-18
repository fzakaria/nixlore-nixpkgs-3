From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Sun, 18 Nov 2018 14:53:53 +0000
Message-ID: <47724.c439698737@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-439698737
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we need to revert this. I use st 0.8.1 and have dmenu installed separately. The codepoint feature works fine without a wrapper. I suggest to leave st as is and treat dmenu as an optional dependency that needs to be in PATH if you want to use it.
