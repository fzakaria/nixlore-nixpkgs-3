From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs24Packages.haskellMode updated to latest git.
Date: Wed, 17 Dec 2014 14:53:51 +0000
Message-ID: <5367.c67332807@nixpkgs.nixlore.dev>
In-Reply-To: <5367@nixpkgs.nixlore.dev>
References: <5367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5367#issuecomment-67332807
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `git` URLs is that users who are behind a firewall usually cannot access them. HTTP access typically works fine, though. As such, I'd rather not depend on git to fetch this package.
