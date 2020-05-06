From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: build package with go 1.13
Date: Wed, 06 May 2020 16:30:43 +0000
Message-ID: <87115.c624753550@nixpkgs.nixlore.dev>
In-Reply-To: <87115@nixpkgs.nixlore.dev>
References: <87115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87115#issuecomment-624753550
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: It seemed to me like this is the most viable approach, as I coudl not see how this could/should be changed inside the package, even if the change is tied to the actual gitea version.
However, remembering to remove this on next major version will be hard, I guess. :sweat_smile:
