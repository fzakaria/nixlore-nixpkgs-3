From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: init at 1.0.2
Date: Thu, 05 Dec 2019 21:41:19 +0000
Message-ID: <75042.r327868971@nixpkgs.nixlore.dev>
In-Reply-To: <75042@nixpkgs.nixlore.dev>
References: <75042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75042#pullrequestreview-327868971
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems a wrapper is needed for `oq` to find `jq` when it's not in the environments path. I've added code suggestions.
