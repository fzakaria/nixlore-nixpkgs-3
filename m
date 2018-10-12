From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not wrap with `go get` tools
Date: Fri, 12 Oct 2018 20:06:15 +0000
Message-ID: <48284.r164390827@nixpkgs.nixlore.dev>
In-Reply-To: <48284@nixpkgs.nixlore.dev>
References: <48284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48284#pullrequestreview-164390827
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. People using `go` imperatively would have to make sure the required SCM tools are installed and in PATH. It's mostly git anyway, which is usually installed. I think that's fine and the reduction in closure size is worth a minor inconvenience.

Reviewed-by: xeji <xeji@users.noreply.github.com>
