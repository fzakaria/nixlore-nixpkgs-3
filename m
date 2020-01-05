From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: backport latest releases to release-19.09
Date: Sun, 05 Jan 2020 23:30:31 +0000
Message-ID: <76983.c570959464@nixpkgs.nixlore.dev>
In-Reply-To: <76983@nixpkgs.nixlore.dev>
References: <76983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76983#issuecomment-570959464
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is likely to contain several known bugs.

If this statement becomes more concrete we can reopenthis issue for discussion possibly, though I think most relevant parties agree current stance is either the right stance, or at least acceptable 

There is a `package` option in the `gitea` module and it is probably best to set that to `unstable.gitea`.
