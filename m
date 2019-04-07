From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: allow user configuration of fuse.conf
Date: Sun, 07 Apr 2019 20:51:15 +0000
Message-ID: <53074.c480628584@nixpkgs.nixlore.dev>
In-Reply-To: <53074@nixpkgs.nixlore.dev>
References: <53074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53074#issuecomment-480628584
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@furrycatherder thanks for this PR it would do the job but unfortunately I have to close it in favor of #59043. The advantage of the approach in #59043 is that it does not require a rebuild of `fuse3` when changing the defaults. And since a lot of packages depend on `fuse3` it could take very long to rebuild one's system.
