From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Thu, 08 Feb 2018 12:32:47 +0000
Message-ID: <34589.c364098082@nixpkgs.nixlore.dev>
In-Reply-To: <34589@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-364098082
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Security and testing. Give it some thought how these are affected by the use of pypi2nix.

ACK, you're right.

> That's why most of our packages have tests, so we can see this happen, and we typically see it happen! It just requires maintainers of these packages to actively maintain their package.

Okay then, I already started chasing and fixing some build/test issues of flexget, however I lack the inside knowledge in how Python packaging works in Nix, so I had some broken tests where I didn't know how to fix them.
Will push the branch, then we can see what we can do next ok? :-)
