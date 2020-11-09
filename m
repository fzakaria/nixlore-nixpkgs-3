From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Mon, 09 Nov 2020 15:20:29 +0000
Message-ID: <83219.c724079886@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#issuecomment-724079886
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dredozubov  what kind of error have you encountered ? Maybe we can rebase and merge and fix that afterwards ?
What I've noticed is that the kubernetes 2 doesn't seem to have an `init` command ? (yet it returns v2.16.5). I dont know much about helm but that seemed fishy.
