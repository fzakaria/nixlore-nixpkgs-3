From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Sat, 15 Sep 2018 22:13:10 +0000
Message-ID: <46603.c421643757@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-421643757
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users might use `fetchGit` in their configuration, for example in order to obtain packages from a nixpkgs fork.
