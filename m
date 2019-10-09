From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Wed, 09 Oct 2019 21:07:37 +0000
Message-ID: <70879.c540198400@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540198400
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, it looks like [3a6e362](https://github.com/NixOS/nixpkgs/commit/3a6e362ec34c31357b8fbc950a50b43fd7e6a761#diff-6967ff0d62d213fc6cd7c7d8207e3f11R113-R115) is when we started rm'ing `libmariadb.so` but only re-symlinking it as `libmysqlclient.so` and `libmysqlclient_r.so`.
