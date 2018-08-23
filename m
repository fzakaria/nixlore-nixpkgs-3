From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Thu, 23 Aug 2018 20:43:09 +0000
Message-ID: <45366.c415564561@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415564561
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that didn't fix the Darwin build. I suggest you limit platforms to `platforms.linux` so we can merge this. Anyone who wants to use this on a Mac can fix it later.
