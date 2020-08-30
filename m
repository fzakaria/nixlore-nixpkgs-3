From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmage: init at 1.4.42V6
Date: Sun, 30 Aug 2020 23:09:31 +0000
Message-ID: <82655.c683482672@nixpkgs.nixlore.dev>
In-Reply-To: <82655@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655#issuecomment-683482672
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally they should have some logic like, `"write_dir=${XDG_CACHE_HOME:-$HOME/.cache}/xmage"`
