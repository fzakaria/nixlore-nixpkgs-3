From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `gitfs` doesn't work (needs to write `/var/lib/gitfs`)
Date: Sun, 22 Aug 2021 13:41:43 +0000
Message-ID: <68986.c903271018@nixpkgs.nixlore.dev>
In-Reply-To: <68986@nixpkgs.nixlore.dev>
References: <68986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68986#issuecomment-903271018
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is now fixed: There is now a `repo_path` option that allows placing the repo anywhere in the filesystem.
