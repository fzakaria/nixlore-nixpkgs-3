From: "vidyu" <vidyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Sun, 03 May 2020 07:54:41 +0000
Message-ID: <46603.c623070795@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-623070795
X-GitHub-Login: vidyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tanks for the solutions. Unfortunately `fetchTarball` isn't an option for now. I'm fetching private repo from gitlab. When I install git, then `switch` and then add the derivation that uses `fetchGit`, it's working. I've hoped for only one `switch` and no global git.
