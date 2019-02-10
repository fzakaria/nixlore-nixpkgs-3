From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix manual Makefile by including function doc generation
Date: Sun, 10 Feb 2019 20:01:03 +0000
Message-ID: <55040.c462166780@nixpkgs.nixlore.dev>
In-Reply-To: <55040@nixpkgs.nixlore.dev>
References: <55040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55040#issuecomment-462166780
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When reproducing the failure/success, be sure you `make clean`, as the file isn't re-generated without cleaning.
