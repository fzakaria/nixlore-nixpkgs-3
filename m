From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Wed, 04 Sep 2019 21:44:14 +0000
Message-ID: <45299.c528099605@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-528099605
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're using released 1.2 without any patches. We don't test gf2x directly, only indirectly through the tests of reverse-dependencies.

However it has been a year and I don't quite remember the details of this problem.
