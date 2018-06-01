From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Fri, 01 Jun 2018 22:37:03 +0000
Message-ID: <41371.c394027250@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394027250
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I'll fix it. I built with `--run "export PREFIX"` and it worked! I didn't know about the `--run` flag. So I'll rebase this right without relying on that other pull request.
