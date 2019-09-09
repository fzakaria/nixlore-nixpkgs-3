From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-extensions: 2.1.4 -> 2.2.1
Date: Mon, 09 Sep 2019 22:46:57 +0000
Message-ID: <68004.c529696218@nixpkgs.nixlore.dev>
In-Reply-To: <68004@nixpkgs.nixlore.dev>
References: <68004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68004#issuecomment-529696218
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I could reproduce the issue building this on macOS.

One test required localhost networking and an another issue is now reported upstream:
https://github.com/django-extensions/django-extensions/pull/1417

I included the proposed upstream patch in this PR to fix the test failure.
