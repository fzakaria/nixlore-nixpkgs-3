From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 16:18:40 +0000
Message-ID: <21822.c274340560@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-274340560
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know, I was just using 'casting' to describe the parentheses syntax.

If you really want to compare with C or Java syntax, it is much more
similar to an `if` construct (as in `if (b) ++x`; from this snippet, it
would make no sense to refer only to the `(b) ++x` fragment).

Back to the topic of this PR, the Nixpkgs contributor guide has [clear
recommendations on how to name
packages](https://nixos.org/nixpkgs/manual/#sec-package-naming),
specially when packaging “not a release but a commit from a repository”.
So please prepend `unstable-` to the version attribute (or insert it in
the name attribute).
