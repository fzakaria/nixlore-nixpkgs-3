From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proofgeneral_HEAD: fix
Date: Thu, 25 May 2017 18:28:00 +0000
Message-ID: <25905.c304086496@nixpkgs.nixlore.dev>
In-Reply-To: <25905@nixpkgs.nixlore.dev>
References: <25905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25905#issuecomment-304086496
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the default `proofgeneral` package which still references the `pg.patch` file.  I'm not familiar with proofgeneral versioning, should we make HEAD the default or revert the patch deletion?
