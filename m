From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs: fix entropy
Date: Thu, 17 Nov 2016 22:30:32 +0000
Message-ID: <20446.c261390633@nixpkgs.nixlore.dev>
In-Reply-To: <20446@nixpkgs.nixlore.dev>
References: <20446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20446#issuecomment-261390633
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK fair enough :thumbsup:. I guess it will fail trying to open `/dev/urandom`. I also had this package dragged in as a dependency, so this build fix will be helpful.
