From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages: 2016-03-22 -> 2016-04-02
Date: Sat, 02 Apr 2016 18:09:05 +0000
Message-ID: <14403.c204767470@nixpkgs.nixlore.dev>
In-Reply-To: <14403@nixpkgs.nixlore.dev>
References: <14403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14403#issuecomment-204767470
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: @abbradar

Automating this is something I've thought about as well, but I think it would be best to integrate this into nixpkgs. Like a script at `maintainers/daily.sh` that gets run every day by the build farm and then automatically pushes to the repo (or does a PR). Doing regular commits for the rust index alone would create too much noise I think.
