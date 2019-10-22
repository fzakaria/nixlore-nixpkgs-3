From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Remove unused extraFlagsArray feature
Date: Tue, 22 Oct 2019 17:09:08 +0000
Message-ID: <69370.c545061605@nixpkgs.nixlore.dev>
In-Reply-To: <69370@nixpkgs.nixlore.dev>
References: <69370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69370#issuecomment-545061605
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just hit unstable yesterday and I use this pretty frequently, what is the recommended replacement? Something like `--run 'set -- --something "$@"'` maybe?
