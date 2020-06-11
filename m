From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Thu, 11 Jun 2020 07:44:10 +0000
Message-ID: <82043.c642473156@nixpkgs.nixlore.dev>
In-Reply-To: <82043@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#issuecomment-642473156
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was probably not introduced by this update, but there is a lot unnecessary files in the output path. like .md files .html a .gitignore a .travis.yml and even windows executables.
Would be nice If there would be less stuff which is not needed
