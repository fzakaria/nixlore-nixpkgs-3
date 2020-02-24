From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stestr: init at 2.6.0
Date: Mon, 24 Feb 2020 14:25:17 +0000
Message-ID: <78879.c590344447@nixpkgs.nixlore.dev>
In-Reply-To: <78879@nixpkgs.nixlore.dev>
References: <78879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78879#issuecomment-590344447
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I'm OK with letting this PR lapse, but thanks for your review. I'd originally thought several packages needed ``stestr`` (see linked PRs), but I found they can be tested with ``pytest``, which is simpler/better-supported. Maybe slightly slower tests b/c not parallelized, but acceptable. And if I really need parallel tests, I can do that with ``pytest-xdist``.
