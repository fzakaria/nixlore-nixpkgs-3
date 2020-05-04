From: "vidyu" <vidyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Mon, 04 May 2020 04:52:02 +0000
Message-ID: <46603.c623255921@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-623255921
X-GitHub-Login: vidyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Mic92 ! I had some problems finding the right `sha256`, but it's working like expected and I don't need to make two switches (one for git and one for the nodejs package).
