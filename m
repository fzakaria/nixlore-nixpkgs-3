From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add package.el-based emacs package builder
Date: Tue, 10 Feb 2015 22:30:35 +0000
Message-ID: <6250.c73798378@nixpkgs.nixlore.dev>
In-Reply-To: <6250@nixpkgs.nixlore.dev>
References: <6250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6250#issuecomment-73798378
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately because of the sourceforge outage I cannot try these, but it looks good. If you rebase these you can now use `fetchFromGitorious` instead of `fetchgit` for `evil` and `goto-chg`.
