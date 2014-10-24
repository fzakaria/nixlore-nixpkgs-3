From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix python26Packages.sqlite3
Date: Fri, 24 Oct 2014 09:10:07 +0000
Message-ID: <4646.c60362719@nixpkgs.nixlore.dev>
In-Reply-To: <4646@nixpkgs.nixlore.dev>
References: <4646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4646#issuecomment-60362719
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas `python27Packages.sqlite3` works without problems. I think python 2.6 was the only version with this "**Fake the build environment that setup.py expects**"-workaround
