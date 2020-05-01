From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] emacs: improve setup hook
Date: Fri, 01 May 2020 22:55:00 +0000
Message-ID: <86491.c622601182@nixpkgs.nixlore.dev>
In-Reply-To: <86491@nixpkgs.nixlore.dev>
References: <86491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86491#issuecomment-622601182
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK. Then I think this PR can be closed, the two commits that are fixing the `EMACSLOADPATH` problem are already in the release-20.03 branch and should be available in the next successful channel build.

Indeed, this PR only includes one of the necessary patches and if you look at the changes you'll notice that it is actually undoing the necessary https://github.com/NixOS/nixpkgs/commit/d3eeaec67eba89802ebdae843a7dffe19fa15f63 commit 😀
