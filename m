From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: include all supporting tools
Date: Fri, 13 Jan 2017 13:08:01 +0000
Message-ID: <21846.c272439127@nixpkgs.nixlore.dev>
In-Reply-To: <21846@nixpkgs.nixlore.dev>
References: <21846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21846#issuecomment-272439127
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the tests can run in the current build as they require the "boch" make-style tool which we are only building with this PR.
