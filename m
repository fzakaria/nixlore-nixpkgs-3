From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix build on darwin
Date: Thu, 24 Nov 2016 19:28:57 +0000
Message-ID: <20684.c262835331@nixpkgs.nixlore.dev>
In-Reply-To: <20684@nixpkgs.nixlore.dev>
References: <20684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20684#issuecomment-262835331
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 note that @edolstra [cherry picked](https://github.com/NixOS/nixpkgs/commit/18ff275f171ac8d9048aca976a14ab13d55d3ed7) my postgresql-9.6 patch (which introduced the darwin error) on `release-16.09`. So the fix should also be cherry picked on that branch.
