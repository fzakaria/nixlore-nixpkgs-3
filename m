From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: create temporary secrets directory in /tmp and not in cwd
Date: Sun, 17 Jan 2021 08:29:33 +0000
Message-ID: <73780.c761754117@nixpkgs.nixlore.dev>
In-Reply-To: <73780@nixpkgs.nixlore.dev>
References: <73780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73780#issuecomment-761754117
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested this change with `deploy-rs`. Is there any chance of backporting this to 20.09? It seems like a pretty inconsequential fix to backport.
