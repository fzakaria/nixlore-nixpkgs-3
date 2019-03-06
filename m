From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: downgrade graphviz to 2.32
Date: Wed, 06 Mar 2019 23:58:53 +0000
Message-ID: <56957.c470325994@nixpkgs.nixlore.dev>
In-Reply-To: <56957@nixpkgs.nixlore.dev>
References: <56957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56957#issuecomment-470325994
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no consensus on moving package defaults (as opposed to option defaults) to the expressions themselves. I think we should, but changes like these are in progress ATM, so I think this PR is okay as is for now.
