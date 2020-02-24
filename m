From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: disable tests on 32bit systems
Date: Mon, 24 Feb 2020 13:42:36 +0000
Message-ID: <80888.c590325424@nixpkgs.nixlore.dev>
In-Reply-To: <80888@nixpkgs.nixlore.dev>
References: <80888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80888#issuecomment-590325424
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I showed upstream  the trace and it appears the test suite is running out of stack space.
Disabling the tests on 32bit system should be the right thing to do.
