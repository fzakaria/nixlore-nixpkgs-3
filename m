From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 28 Nov 2018 22:10:06 +0000
Message-ID: <49717.c442624124@nixpkgs.nixlore.dev>
In-Reply-To: <49717@nixpkgs.nixlore.dev>
References: <49717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49717#issuecomment-442624124
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR shouldn't really depend on anything, though it will be pretty much useless since without #49716 it'll just do the same thing. Though it seems better to merge the PRs if I'm going to use `passthru`.
