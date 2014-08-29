From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: updates and other maintenance
Date: Fri, 29 Aug 2014 16:27:21 +0000
Message-ID: <3860.c53898693@nixpkgs.nixlore.dev>
In-Reply-To: <3860@nixpkgs.nixlore.dev>
References: <3860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3860#issuecomment-53898693
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c It doesn't do autodetection by default. The default is `openblas.preferLocalBuild = false`, which does a reproducible build or downloads from a binary cache.
