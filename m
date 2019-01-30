From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: sysconfig: fix paths
Date: Wed, 30 Jan 2019 20:35:15 +0000
Message-ID: <54486.c459098780@nixpkgs.nixlore.dev>
In-Reply-To: <54486@nixpkgs.nixlore.dev>
References: <54486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54486#issuecomment-459098780
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the proposed pull request and it fixes the issue for me. Thank you @averelld.

I would welcome a quick merge as 2526f9f breaks Pythons ```sysconfig``` module fundamentally and as a result also any code using it.
