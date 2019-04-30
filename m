From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: don't execute postBuild twice
Date: Tue, 30 Apr 2019 20:01:01 +0000
Message-ID: <60502.r232375777@nixpkgs.nixlore.dev>
In-Reply-To: <60502@nixpkgs.nixlore.dev>
References: <60502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60502#pullrequestreview-232375777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only time I could see this being useful is if somebody wanted to modify the wrapped executables, which I think should never be required.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
