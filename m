From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Sat, 02 Jun 2018 00:50:30 +0000
Message-ID: <41371.c394043835@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394043835
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `--argv0` doesn't help either, because `exec -a` doesn't seem to have an effect on shell scripts with a shebang.
