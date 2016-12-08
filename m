From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pager in pure env: git fails
Date: Thu, 08 Dec 2016 10:22:15 +0000
Message-ID: <20997.c265705582@nixpkgs.nixlore.dev>
In-Reply-To: <20997@nixpkgs.nixlore.dev>
References: <20997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20997#issuecomment-265705582
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a common issue with applications that need a pager. You'll notice it also e.g. when calling the help function from Python when using --pure. When I noticed I added less to the closure but this was later reverted (https://github.com/NixOS/nixpkgs/issues/17034).
